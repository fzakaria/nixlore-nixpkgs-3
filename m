From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.hypothesis: 6.168.1 -> 6.178.0
Date: Sun, 27 Dec 2026 21:10:45 +0000
Message-ID: <608223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608223
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
error: Cannot build '/nix/store/dvkk4xyca5qja3plrajjq8w7mz62dabj-python3.14-hypothesis-6.168.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gkxr1hg349rlpf2z9j6zn1plbvfas75a-python3.14-hypothesis-6.168.1-dist
         /nix/store/rxvkpjapvn4azrvnxpmw28dkw05qc8si-python3.14-hypothesis-6.168.1
       Last 25 log lines:
       > 6 snapshots passed.
       > ============================= slowest 20 durations =============================
       > 48.79s call     hypothesis/tests/cover/test_invert.py::test_aware_datetimes_with_default_timezones
       > 42.82s call     hypothesis/tests/cover/test_invert.py::test_timezones
       > 35.35s call     hypothesis/tests/cover/test_observability.py::test_observability
       > 21.12s call     hypothesis/tests/cover/test_threading.py::test_run_given_concurrently
       > 15.28s call     hypothesis/tests/cover/test_stateful.py::test_saves_failing_example_in_database
       > 14.78s call     hypothesis/tests/cover/test_simple_collections.py::test_dictionaries_of_fixed_length[9]
       > 14.76s call     hypothesis/tests/cover/test_recursive.py::test_can_set_exact_leaf_count
       > 12.04s call     hypothesis/tests/cover/test_regex.py::test_matching[True-True-\\d-is_digit]
       > 11.98s call     hypothesis/tests/cover/test_observability.py::test_nodes_json_roundtrips
       > 11.75s call     hypothesis/tests/cover/test_slices.py::test_step_will_be_negative
       > 11.36s call     hypothesis/tests/cover/test_slices.py::test_start_will_equal_0
       > 11.13s call     hypothesis/tests/cover/test_stateful.py::test_multiple_rules_same_func
       > 10.23s call     hypothesis/tests/cover/test_randoms.py::test_seeding_to_different_values_does_not_synchronize[True]
       > 9.81s call     hypothesis/tests/cover/test_lookup_py37.py::test_resolving_standard_mutable_mapping_as_generic
       > 9.79s call     hypothesis/tests/cover/test_invert.py::test_timezone_keys
       > 9.34s call     hypothesis/tests/cover/test_observability.py::test_only_receives_callbacks_from_this_thread
       > 8.96s call     hypothesis/tests/cover/test_slices.py::test_stop_will_equal_size[10]
       > 8.65s call     hypothesis/tests/cover/test_stateful.py::test_min_steps_argument
       > 8.40s call     hypothesis/tests/cover/test_database_backend.py::TestGADReads::runTest
       > 8.20s call     hypothesis/tests/cover/test_unittest.py::test_subTest_no_self[err0]
       > =========================== short test summary info ============================
       > FAILED tests/cover/test_threading.py::TestNoDifferingExecutorsHealthCheck::test_a[1] - pluggy.PluggyTeardownRaisedWarning: A plugin raised an exception during an ...
       > ====== 1 failed, 3998 passed, 10 skipped, 3 xfailed in 161.95s (0:02:41) =======
       For full logs, run:
         nix log /nix/store/dvkk4xyca5qja3plrajjq8w7mz62dabj-python3.14-hypothesis-6.168.1.drv
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608223
base-commit: f2ead24adf7449ec7547b325f637b8231dcd5de4
