From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.8 -> 3.8b
Date: Tue, 22 Dec 2026 02:54:52 +0000
Message-ID: <599888.c7934993096@nixpkgs.nixlore.dev>
In-Reply-To: <599888@nixpkgs.nixlore.dev>
References: <599888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599888#issuecomment-7934993096
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222025452.33QM1elFypCW7Sh0NOT15pQOE4OqUsocBKiqX196AhY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599888`
Commit: `2381b8a86e198266a5fb954700243ce77a05075b`

---
### `aarch64-darwin`

  ❌ 7 packages failed to build:

- arsenal
- python314Packages.libtmux
- python313Packages.libtmux
- tmuxPlugins.tmux-window-name
- tmuxp
- python314Packages.presenterm-export
- python313Packages.presenterm-export

  ✅ 12 packages built:

- hostmux
- gwq
- byobu
- overmind
- smux
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.search-panes
- wemux
- tmuxPlugins.pass
- germinal

---

python314Packages.libtmux
<pre>ERROR tests/test_window.py::test_window_search_panes_no_filter_equivalent_to_property - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_bell_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_active_sessions_list] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_activity_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_bigger] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_format] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_end_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_flags] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_active_clients_list] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_last_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_refresh_raises_when_window_id_is_none - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_start_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_flags_field_returns_string - OSError: No username set in the environment
ERROR tests/test_window.py::test_rename_window_name_starting_with_a_dash - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_silence_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_new_pane - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_display_message_text_starting_with_a_dash - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_visible_layout] - OSError: No username set in the environment
ERROR tests/test_window.py::test_select_pane_index_targets_its_own_window - OSError: No username set in the environment
====================== 1661 errors, 3322 rerun in 13.23s =======================</pre>

python313Packages.libtmux
<pre>ERROR tests/test_window.py::test_window_zoomed_flag_field_toggle - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_activity_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_search_panes_filter_by_id - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_bigger] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_flags] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_end_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_active_sessions_list] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_search_panes_no_filter_equivalent_to_property - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_silence_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_last_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_format] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_start_flag] - OSError: No username set in the environment
ERROR tests/test_window.py::test_rename_window_name_starting_with_a_dash - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_refresh_raises_when_window_id_is_none - OSError: No username set in the environment
ERROR tests/test_window.py::test_select_pane_index_targets_its_own_window - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_format_field_declared_and_hydrated[window_visible_layout] - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_flags_field_returns_string - OSError: No username set in the environment
ERROR tests/test_window.py::test_new_pane - OSError: No username set in the environment
ERROR tests/test_window.py::test_window_display_message_text_starting_with_a_dash - OSError: No username set in the environment
======================= 1661 errors, 3322 rerun in 7.25s =======================</pre>
