## [1.2.3] - 2026-12-03

### Changed
- **Accessible Sort State & Pagination Indicator (`src/table.c`)**:
  - Emit `aria-sort` and `hyle-sort-active` class on the active sort column header and render `Page N / M` pagination label (`63ca6cf`).

## [1.2.2] - 2026-12-02

### Added
- **Mobile Static Libraries (`android-lib` + `ios-lib`) (`.github/workflows/ci.yml`)**:
  - Enabled Android (`arm64-v8a`, `x86_64`) and iOS (`arm64` device/simulator + `libhyle-bud.xcframework.zip`) static library packaging and publishing (`c39fe69`, `ab46239`).

### Changed
- **`libstele` `stl_json` Migration (`include/hyle-bud/hyle-bud.h`, `npm/include/hyle-bud/hyle-bud.h`, `src/libhyle-bud.c`, `src/picker.c`, `Makefile`, `hyle-bud.pc`, `npm/hyle-bud.pc`, `.github/workflows/ci.yml`)**:
  - Replaced `json-c` with `libstele`'s `stl_json` across public headers, state/picker JSON serialization, pkg-config files, and CI dependencies (`9a20477`).
- **Portable `libstele/mk` Build Modernization (`Makefile`, `Doxyfile`)**:
  - Migrated to `include ttypt/include.mk` via Make search paths, dropped legacy `../mk` fallback, and eliminated duplicate `$(shell)`/`!=` forks (`d23ae60`, `868fdd1`, `bcbc5ab`, `1ae52ac`, `767a3b9`).
- **Standardized Package Metadata (`npm/package.json`, `npm/README.md`)**:
  - Standardized author (`Paulo Quirino <quirinpa@gmail.com>`), `BSD-2-Clause` license, and expanded `npm/README.md` documentation (`78c0a1f`).

### Removed
- **Duplicate Fragment Script (`htdocs/hyle-fragments.js`, `npm/dist/hyle-fragments.js`)**:
  - Removed redundant `htdocs/hyle-fragments.js` and `npm/dist/hyle-fragments.js` (`07797d6`); partial-refresh fragment caching and Web HAL capability registration live in `htdocs/hyle-cap.js` and `npm/dist/hyle-cap.js` (`@tty-pt/hyle-bud/cap`).

## [1.2.1] - 2026-11-16

### Changed
- **Windows (`winget` / MinGW-w64) Packaging (`Makefile`, `.github/workflows/ci.yml`)**:
  - Added `LDLIBS-libhyle-bud-Windows := -lhyle-source -lstele` and configured `winget` in `publish_to` (`deb`, `apk`, `rpm`, `pacman`, `brew`, `openbsd`, `winget`).

## [1.2.0] - 2026-11-13

### Added
- **Fragment Engine, Capability Module & In-Memory Cache (`htdocs/hyle-fragments.js`, `htdocs/hyle-cap.js`, `npm/dist/hyle-cap.js`, `src/hyle-bud-cache.c`)**:
  - Implemented fragment caching, client-side rendering (`hyle-fragments.js`), and Web HAL capability registration (`hyle-cap.js`).
  - Added in-memory cache operations in `src/hyle-bud-cache.c` and exported APIs in `include/hyle-bud/hyle-bud.h`.
  - Added form parsing, filter enhancements, and table row render optimizations.

## [1.1.1] - 2026-11-03

- **Standalone `@tty-pt/hyle-bud` Package & Ecosystem Synchronization**:
  - Published `@tty-pt/hyle-bud` providing schema table and form binding helpers for modern Node.js and Web applications.
  - Linked against decoupled `@tty-pt/bud` and `@tty-pt/hyle`.
  - Aligned with `libhyle` token storage and `libbud` namespaced WASM host imports.
  - Hardened pure-C isomorphic field filters and table bindings.

## [1.0.1]

- **Ecosystem Synchronization**: Rebuilt and synchronized with Hyle 1.4.0, Hyle-Source 1.1.0, and Corm 2.0.0.

## [1.0.0]

- **First stable release** — the schema-driven UI bridge that renders Bud HTML components directly from Hyle canonical data schemas (`hyle_schema_desc_t`). The **only** library in the stack permitted to link both `hyle` and `bud`; every filter, form, picker, and table on the platform is built through it — natively for SSR and, via the WASM bridge, in the browser.
- **Schema-driven filters**: `hyle_bud_filter` draws the exact control from a field descriptor (text search, boolean switch, single-reference dropdown, multi-reference facet picker, omnisearch); `hyle_bud_filter_scoped` adds an integer scope for repeated rows/tables/cards, `hyle_bud_filter_group` builds a whole filter bar, `hyle_bud_filter_from_schema` renders one field with caller-supplied static options.
- **Declarative forms**: `hyle_bud_form` builds a complete HTML POST form from a schema — labels, typed inputs, HTML validation attributes, optional hidden CSRF token, submit/cancel — prefilled from a C record or empty.
- **Omni-dropdown pickers**: `hyle_bud_picker_field`/`hyle_bud_action_picker`, fragment-route slots via `hyle_bud_picker_slots`/`hyle_bud_picker_rows` (infinite-scroll option chunks), active-picker discovery via `hyle_bud_pick_find_active_scope`/`_picker_view_collect_*`. Degrades to plain HTML forms with JavaScript off.
- **Tables & row actions**: `hyle_bud_table`/`_header`/`_body` render sortable listing tables; `hyle_bud_table_actions` uses a stretched overlay (`LINK` opens `/module/{id}`, `SUBMIT` posts via the HTML5 `form=` attribute — No-JS friendly); `hyle_bud_pagination` renders paging controls.
- **WASM state hydration**: `hyle_bud_state_apply`/`_len` unpack server-rendered `bud-state` JSON into C state structs with zero-copy stride layouts; `hyle_bud_state_overlay_from_desc`/`_overlay_array` serialize back; `hyle_bud_picker_state_from_json`/`_to_json` carry picker state across the wire.
- **i18n**: `hyle_bud_set_translator` installs a `const char *(*)(const char *)` callback; `hyle_bud_tr` routes every UI label through it.
- **Widgets**: `hyle_bud_text_input`, `hyle_bud_filter_field`, `hyle_bud_multiselect_field`, `hyle_bud_reference_select_dropdown`, `hyle_bud_ms_reset`.
- **Picker DTOs**: re-exports `hyle_option_t`, `hyle_picker_desc_t`, `hyle_picker_entry_t`, `hyle_picker_view_t`, `hyle_picker_buffer_t` from `<hyle-source/picker.h>` as `hyle_bud_*` typedefs.
- **WASM**: include `hyle-bud-wasm.mk` to add `filter.c`, `table.c`, `picker.c`, `form.c`, and `libhyle/src/url.c` to a WASM module's sources.
- **Dependencies**: `libhyle`, `libbud`, `libhyle-source`, `libcorm`, `json-c`.