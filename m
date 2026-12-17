From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-check: disable test
Date: Thu, 17 Dec 2026 05:12:45 +0000
Message-ID: <603382.c7795921578@nixpkgs.nixlore.dev>
In-Reply-To: <603382@nixpkgs.nixlore.dev>
References: <603382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603382#issuecomment-7795921578
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603382`
Commit: `22b513095fce97226679a59a1bc919d77d90462d`

---
### `x86_64-linux`

  ✅ 23 packages built:

- calibre-web
- gcovr
- keeper-commander
- liberaforms
- fittrackee
- minuspod
- netgen (python314Packages.netgen-mesher)
- octoprint
- libretranslate
- python313Packages.gcovr
- python313Packages.hebg
- python313Packages.flask-limiter
- python313Packages.netgen-mesher
- python313Packages.pytest-check
- python313Packages.staticjinja
- python314Packages.flask-limiter
- python314Packages.gcovr
- python314Packages.hebg
- python314Packages.libretranslate
- python314Packages.pytest-check
- python314Packages.staticjinja
- staticjinja
- python313Packages.libretranslate

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- gcovr
- python313Packages.gcovr
- python314Packages.gcovr

  ✅ 20 packages built:

- calibre-web
- keeper-commander
- liberaforms
- fittrackee
- minuspod
- netgen (python314Packages.netgen-mesher)
- octoprint
- libretranslate
- python313Packages.hebg
- python313Packages.flask-limiter
- python313Packages.netgen-mesher
- python313Packages.pytest-check
- python313Packages.staticjinja
- python314Packages.flask-limiter
- python314Packages.hebg
- python314Packages.libretranslate
- python314Packages.pytest-check
- python314Packages.staticjinja
- staticjinja
- python313Packages.libretranslate

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- gcovr
- keeper-commander
- python313Packages.gcovr
- python314Packages.gcovr

  ✅ 16 packages built:

- calibre-web
- netgen (python314Packages.netgen-mesher)
- octoprint
- python313Packages.flask-limiter
- libretranslate
- python313Packages.hebg
- python313Packages.netgen-mesher
- python313Packages.pytest-check
- python313Packages.staticjinja
- python314Packages.flask-limiter
- python314Packages.hebg
- python314Packages.libretranslate
- python314Packages.pytest-check
- python313Packages.libretranslate
- python314Packages.staticjinja
- staticjinja

---

Error logs: `aarch64-linux`

gcovr
<pre>ERROR tests/nested/test_nested.py::test_oos - AssertionError: Following markers were not used: txt, sonarqube, lcov, json...
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir_without_search_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/compare/test_compare.py::test[equal] - AssertionError: Following markers were not used: html, txt, json
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_root_dir_without_object_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/exclusion/test_exclusion.py::test_exclude_line_custom - AssertionError: Following markers were not used: txt, sonarqube, lcov, jaco...
ERROR tests/exclusion/test_exclusion.py::test_exclude_branch - AssertionError: Following markers were not used: sonarqube, lcov, jacoco, c...
ERROR tests/simple/test_simple.py::test_directory_output - AssertionError: Following markers were not used: sonarqube, lcov, jacoco, c...
ERROR tests/nested/test_nested.py::test_standard - AssertionError: Following markers were not used: txt, sonarqube, markdown, ...
ERROR tests/exclusion/test_exclusion.py::test_exclude_branch_without_hit - AssertionError: Following markers were not used: sonarqube, lcov, jacoco, c...
ERROR tests/html/test_html.py::test_nested[filter] - AssertionError: Following markers were not used: html
ERROR tests/html/test_html.py::test_details[theme-boost-blue] - AssertionError: Following markers were not used: html
ERROR tests/exclusion/test_exclusion.py::test_exclude_line_branch[all] - AssertionError: Following markers were not used: txt, sonarqube, lcov, jaco...
ERROR tests/html/test_html.py::test_details[sort-none] - AssertionError: Following markers were not used: html
ERROR tests/exclusion/test_exclusion.py::test_exclude_directories_relative - AssertionError: Following markers were not used: sonarqube, lcov, jacoco, c...
ERROR tests/html/test_html.py::test_nested[theme-github-static] - AssertionError: Following markers were not used: html
ERROR tests/html/test_html.py::test_nested[theme-boost-blue] - AssertionError: Following markers were not used: html
ERROR tests/template-function/test_template_function.py::test_template_function - AssertionError: Following markers were not used: html, sonarqube, lcov, jac...
ERROR tests/html/test_html.py::test_details[theme-github-static] - AssertionError: Following markers were not used: html
ERROR tests/nested/test_nested.py::test_linked - AssertionError: Following markers were not used: txt, sonarqube, lcov, jaco...
====== 44 failed, 264 passed, 45 skipped, 39 errors in 773.36s (0:12:53) =======</pre>

python313Packages.gcovr
<pre>&lt;&lt;&lt;
STDERR &gt;&gt;&gt;&lt;&lt;&lt;
=========================== short test summary info ============================
FAILED tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir_without_search_dir - Failed: Timeout (&gt;120.0s) from pytest-timeout.
FAILED tests/dot-folder/test_dot_folder.py::test - Failed: Timeout (&gt;120.0s) from pytest-timeout.
FAILED tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_root_dir - Failed: Timeout (&gt;120.0s) from pytest-timeout.
FAILED tests/cmake/test_cmake.py::test_oos_ninja - AssertionError: Exitcode is 0.
FAILED tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_root_dir_without_object_dir - Failed: Timeout (&gt;120.0s) from pytest-timeout.
FAILED tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir - Failed: Timeout (&gt;120.0s) from pytest-timeout.
FAILED tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_root_dir_without_search_dir - Failed: Timeout (&gt;120.0s) from pytest-timeout.
FAILED tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir_without_object_dir - Failed: Timeout (&gt;120.0s) from pytest-timeout.
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir_without_search_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/dot-folder/test_dot_folder.py::test - AssertionError: Following markers were not used: sonarqube, lcov
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_root_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/cmake/test_cmake.py::test_oos_ninja - AssertionError: Following markers were not used: json
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_root_dir_without_object_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_root_dir_without_search_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir_without_object_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
======= 8 failed, 300 passed, 45 skipped, 8 errors in 964.00s (0:16:03) ========</pre>

python314Packages.gcovr
<pre>ERROR tests/filter/test_filter.py::test_relative - AssertionError: Following markers were not used: txt, sonarqube, lcov, jaco...
ERROR tests/exclusion/test_exclusion.py::test_exclude_line_branch[] - AssertionError: Following markers were not used: txt, sonarqube, lcov, jaco...
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_root_dir_without_object_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/html/test_html.py::test_details[sort-uncovered-number] - AssertionError: Following markers were not used: html
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir_without_search_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
ERROR tests/nested/test_nested.py::test_oos - AssertionError: Following markers were not used: txt, sonarqube, lcov, json...
ERROR tests/nested/test_nested.py::test_standard - AssertionError: Following markers were not used: txt, sonarqube, markdown, ...
ERROR tests/nested/test_nested.py::test_threaded - AssertionError: Following markers were not used: json
ERROR tests/compare/test_compare.py::test[equal] - AssertionError: Following markers were not used: html, txt, json
ERROR tests/exclusion/test_exclusion.py::test_exclude_branch - AssertionError: Following markers were not used: sonarqube, lcov, jacoco, c...
ERROR tests/html/test_html.py::test_nested[theme-boost-blue] - AssertionError: Following markers were not used: html
ERROR tests/filter/test_filter.py::test_absolute - AssertionError: Following markers were not used: sonarqube, jacoco, coveral...
ERROR tests/html/test_html.py::test_details[sort-none] - AssertionError: Following markers were not used: html
ERROR tests/html/test_html.py::test_details[theme-boost-green] - AssertionError: Following markers were not used: html
ERROR tests/html/test_html.py::test_nested[sort-uncovered-percentage] - AssertionError: Following markers were not used: html
ERROR tests/split-signature/test_split_signature.py::test - AssertionError: Following markers were not used: sonarqube, lcov, jacoco, c...
ERROR tests/exclusion/test_exclusion.py::test_exclude_branch_without_hit - AssertionError: Following markers were not used: txt, sonarqube, lcov, jaco...
ERROR tests/html/test_html.py::test_nested[theme-github-static] - AssertionError: Following markers were not used: html
ERROR tests/exclusion/test_exclusion.py::test_exclude_line_branch[all] - AssertionError: Following markers were not used: txt, sonarqube, lcov, jaco...
====== 40 failed, 268 passed, 45 skipped, 38 errors in 776.61s (0:12:56) =======</pre>

---

Error logs: `aarch64-darwin`

gcovr
<pre>----------------------------- Captured stderr call -----------------------------

Running in /nix/var/nix/b/3nzy1i2pa12ic7al1lrcyff9jp/source/tests/noncode/output: /nix/store/d5z60i2kw1m1ma3ky1n8vd2gvv1bkaxw-clang-wrapper-21.1.8/bin/clang++ -fPIC -fprofile-arcs -ftest-coverage -std=c++20 -DGCOVR_TEST_USE_CXX_LAMBDA_EXPRESSIONS -o testcase main.cpp
Exitcode 0
STDOUT &gt;&gt;&gt;&lt;&lt;&lt;
STDERR &gt;&gt;&gt;&lt;&lt;&lt;

Running in /nix/var/nix/b/3nzy1i2pa12ic7al1lrcyff9jp/source/tests/noncode/output: ./testcase
Exitcode 0
STDOUT &gt;&gt;&gt;Exit program
&lt;&lt;&lt;
STDERR &gt;&gt;&gt;&lt;&lt;&lt;

Running in /nix/var/nix/b/3nzy1i2pa12ic7al1lrcyff9jp/source/tests/noncode/output: &#x27;&lt;function main at 0x10b8e4ca0&gt;&#x27; --gcov-executable &#x27;/nix/store/gwvf55kk8fbi2v2illf1pjx9az7wni63-llvm-21.1.8/bin/llvm-cov gcov&#x27; --exclude-noncode-lines --json-pretty --json=coverage.json
Exitcode 0
STDOUT &gt;&gt;&gt;&lt;&lt;&lt;
STDERR &gt;&gt;&gt;&lt;&lt;&lt;
=========================== short test summary info ============================
FAILED tests/noncode/test_noncode.py::test - FAILURE: Differences found:
============ 1 failed, 260 passed, 92 skipped in 390.27s (0:06:30) =============</pre>

keeper-commander
<pre>&gt;               raise ValidationError(msg)
E               keepercommander.service.util.exceptions.ValidationError: Port 8080 is already in use

keepercommander/service/config/config_validation.py:39: ValidationError
----------------------------- Captured stdout call -----------------------------
Error searching for record: Mock object has no attribute &#x27;record_cache&#x27;
Error searching for record: Mock object has no attribute &#x27;record_cache&#x27;
----------------------------- Captured stderr call -----------------------------
2026-12-17 04:51:00 [ERROR] keeper_service - Error searching for record: Mock object has no attribute &#x27;record_cache&#x27;
2026-12-17 04:51:00 [ERROR] keeper_service - Error searching for record: Mock object has no attribute &#x27;record_cache&#x27;
------------------------------ Captured log call -------------------------------
ERROR    keeper_service:logging.py:107 Error searching for record: Mock object has no attribute &#x27;record_cache&#x27;
ERROR    keeper_service:logging.py:107 Error searching for record: Mock object has no attribute &#x27;record_cache&#x27;
=========================== short test summary info ============================
FAILED unit-tests/service/test_create_service.py::TestCreateService::test_cloudflare_tunnel_startup_failure - AssertionError: expected call not found.
FAILED unit-tests/service/test_create_service.py::TestCreateService::test_tailscale_advertise_tags_streamlined - keepercommander.service.util.exceptions.ValidationError: Port 8080 is alrea...
FAILED unit-tests/service/test_create_service.py::TestCreateService::test_tailscale_and_ngrok_mutual_exclusion - keepercommander.service.util.exceptions.ValidationError: Port 8080 is alrea...
FAILED unit-tests/service/test_create_service.py::TestCreateService::test_tailscale_omitted_disables_it - keepercommander.service.util.exceptions.ValidationError: Port 8080 is alrea...
FAILED unit-tests/service/test_create_service.py::TestCreateService::test_tailscale_streamlined_configuration - keepercommander.service.util.exceptions.ValidationError: Port 8080 is alrea...
========== 5 failed, 3496 passed, 62 skipped, 118 warnings in 57.77s ===========</pre>

python313Packages.gcovr
<pre>  File &quot;/nix/store/i3zq1gy8vs6y7qcpwqmmszlj2yy658j2-python3.13-gcovr-8.9/lib/python3.13/site-packages/gcovr/formats/gcov/__init__.py&quot;, line 246, in read_report
    return read_report(self.options)
  File &quot;/nix/store/i3zq1gy8vs6y7qcpwqmmszlj2yy658j2-python3.13-gcovr-8.9/lib/python3.13/site-packages/gcovr/formats/gcov/read.py&quot;, line 105, in read_report
    with Workers(
         ~~~~~~~^
        options.gcov_parallel,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;4 lines&gt;...
        },
        ^^
    ) as pool:
    ^
  File &quot;/nix/store/i3zq1gy8vs6y7qcpwqmmszlj2yy658j2-python3.13-gcovr-8.9/lib/python3.13/site-packages/gcovr/formats/gcov/workers.py&quot;, line 210, in __exit__
    raise SanityCheckError(msg)
gcovr.exceptions.SanityCheckError: You must call wait on the contextmanager to get the context of the workers.
=========================== short test summary info ============================
FAILED tests/noncode/test_noncode.py::test - FAILURE: Differences found:
FAILED tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir_without_search_dir - AssertionError: Exitcode is 0.
ERROR tests/coexisting-object-directories/test_coexisting_object_directories.py::test_from_build_dir_without_search_dir - AssertionError: Following markers were not used: txt, sonarqube, coveralls,...
======== 2 failed, 259 passed, 92 skipped, 1 error in 428.29s (0:07:08) ========</pre>

python314Packages.gcovr
<pre>----------------------------- Captured stderr call -----------------------------

Running in /nix/var/nix/b/7as7p1nkb40j56qiaak8qp6qfc/source/tests/noncode/output: /nix/store/d5z60i2kw1m1ma3ky1n8vd2gvv1bkaxw-clang-wrapper-21.1.8/bin/clang++ -fPIC -fprofile-arcs -ftest-coverage -std=c++20 -DGCOVR_TEST_USE_CXX_LAMBDA_EXPRESSIONS -o testcase main.cpp
Exitcode 0
STDOUT &gt;&gt;&gt;&lt;&lt;&lt;
STDERR &gt;&gt;&gt;&lt;&lt;&lt;

Running in /nix/var/nix/b/7as7p1nkb40j56qiaak8qp6qfc/source/tests/noncode/output: ./testcase
Exitcode 0
STDOUT &gt;&gt;&gt;Exit program
&lt;&lt;&lt;
STDERR &gt;&gt;&gt;&lt;&lt;&lt;

Running in /nix/var/nix/b/7as7p1nkb40j56qiaak8qp6qfc/source/tests/noncode/output: &#x27;&lt;function main at 0x10c124ca0&gt;&#x27; --gcov-executable &#x27;/nix/store/gwvf55kk8fbi2v2illf1pjx9az7wni63-llvm-21.1.8/bin/llvm-cov gcov&#x27; --exclude-noncode-lines --json-pretty --json=coverage.json
Exitcode 0
STDOUT &gt;&gt;&gt;&lt;&lt;&lt;
STDERR &gt;&gt;&gt;&lt;&lt;&lt;
=========================== short test summary info ============================
FAILED tests/noncode/test_noncode.py::test - FAILURE: Differences found:
============ 1 failed, 260 passed, 92 skipped in 391.35s (0:06:31) =============</pre>
