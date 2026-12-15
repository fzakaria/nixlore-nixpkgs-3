From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] python3Packages.pypdfium2: 5.15.1 -> 5.15.2
Date: Tue, 15 Dec 2026 03:22:03 +0000
Message-ID: <601165.c7722204686@nixpkgs.nixlore.dev>
In-Reply-To: <601165@nixpkgs.nixlore.dev>
References: <601165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601165#issuecomment-7722204686
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601165`
Commit: `1170f3123affa7737bb7323223f695548dd8df39`

---
### `x86_64-linux`

  ❌ 10 packages failed to build:

- crewai
- python313Packages.docling
- python313Packages.crewai
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.llama-index-readers-docling
- python314Packages.crewai
- scantpaper

  ✅ 51 packages built:

- aclpubcheck
- adscan
- cgt-calc
- alpaca
- docling
- docling-serve
- convertx
- kirocrew
- markitdown
- markitdown-mcp
- mealie
- ocrmypdf
- open-webui
- hindsight-api-slim
- pdfding
- pretix
- python313Packages.camelot
- paperless-ngx
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.paperless-ngx-erechnung
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.paperless-ngx-erechnung
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- smbcrawler
- tocpdf
- python313Packages.markitdown
- xsser
- unstructured-api

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- mealie
- python313Packages.fpdf2
- python313Packages.ocrmypdf

  ✅ 44 packages built:

- aclpubcheck
- cgt-calc
- docling
- kirocrew
- markitdown
- markitdown-mcp
- hindsight-api-slim
- ocrmypdf
- paperless-ngx
- pdfding
- open-webui
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.llama-index-readers-docling
- python313Packages.layoutparser
- python313Packages.paperless-ngx-erechnung
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.docling
- python313Packages.markitdown
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.paperless-ngx-erechnung
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- smbcrawler
- tocpdf
- python314Packages.docling-jobkit
- unstructured-api

---

Error logs: `x86_64-linux`

crewai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.15.18-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.15.18...OK
Repacking wheel as ./crewai-1.15.18-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.15.18-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>

python313Packages.docling-slim
<pre>https://cache.nixos.org/nar/132djyy2fdv5b3ggp8i2lqq3k6z4d4ibkxj91cczagy8hypy25hn.nar.zst
https://cache.nixos.org/nar/0g44v1n2w7zvcqbyv56gfvlfyp2l0l9ax7m7vplwpwlhwdd8r6rb.nar.zst
https://cache.nixos.org/nar/1xq1hczkr8wj1xps5k50csyi245s56w0dxapn4976dplx9ihhgs5.nar.zst
https://cache.nixos.org/nar/0dq0wc6hhspvn5g412lsa1kai7m9m7qh3r7ychzipp9g9p5sd85n.nar.zst
https://cache.nixos.org/nar/0and5y4442ai6w5j06ipczpnskjaxdsm2i9fmgv1y6kbyv47cmfq.nar.zst
https://cache.nixos.org/nar/0jvmr8hhsrfin1qpqssx2jy0526n6kdlf70yicwwjhyr33a97nbs.nar.zst
https://cache.nixos.org/nar/1paygm5pj1za017sli28l1q5k0dpcldx4y29h0hclz8lm425x8na.nar.zst
https://cache.nixos.org/nar/1rkbyjznq3rqf2930n8d31nim2kwr4zbhmmdd09m0cgrl52icz4z.nar.zst
https://cache.nixos.org/nar/06mlq49ad2hpwins0mmcil9q67gghmcs8ln1q8z9jlb5qw69j9vk.nar.zst
https://cache.nixos.org/nar/1zcjzcra6w4x8p87cmzgdgizi3mnszwlzcm69n9m5mdh7p152k4s.nar.zst
https://cache.nixos.org/nar/16dbpdffasz619ih9pijcrqxkh78p5vbcdnxir0cmssbpddnsgmq.nar.zst
https://cache.nixos.org/nar/136pixhsd2n17pp3hdiw5li6y3zagzm3ys4sfp6c3j136f6pq51d.nar.zst
https://cache.nixos.org/nar/1ibzm8vvh79s78zc5ra1jr2ljh4xlgvsjizqh28r5v5k1266kyml.nar.zst
https://cache.nixos.org/nar/124530gfrkf0fhr6qzvdikas1zl18n7hysndmac4383pjn221byv.nar.zst
https://cache.nixos.org/nar/1yidfqx5xwxchi2y3awlmjg2ciwfn44ha3sisamhzi86akbqgcql.nar.zst
https://cache.nixos.org/nar/0cx9s16acrjj126cxpa5fga0k566al81mqn9qx5hgh5vi4dh7660.nar.zst
https://cache.nixos.org/nar/1m3g1yvpixz2ryw5nc2cr5xbkb9rhj165irckdxyk36gfl7m86hd.nar.zst
https://cache.nixos.org/nar/1zl150xxyxpxnzpywhlsg8arsxqdgj4h6yij9kd8xldx7qam2lwp.nar.zst
https://cache.nixos.org/nar/04l7nx90pkg9p1h984kdxgq3mcfdingrhh4fzqs84d39vbghvfmk.nar.zst
https://cache.nixos.org/nar/076cb77b7gmrl4ar6y22kwqm6ip4w774pc156jk5hy4n542xagnl.nar.zst</pre>

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 839 warnings in 284.03s (0:04:44) =</pre>

---

mealie
<pre>/nix/store/93zqvq2rhmqvls0v90k6h96p29mrjcl6-python3-3.14.10/lib/python3.14/socket.py:961: PermissionError
=========================== short test summary info ============================
SKIPPED [1] tests/integration_tests/user_recipe_tests/test_recipe_bulk_import.py:18: Long Running Scraper
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:263: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:284: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:292: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:313: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:321: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:347: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:374: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:400: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:426: requires ldap service in github actions
SKIPPED [6] tests/unit_tests/test_recipe_parser.py:18: Long Running API Test - manually run when updating the parser
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_pins_connection_to_validated_ip - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_falls_back_to_a_reachable_address[ips0] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_falls_back_to_a_reachable_address[ips1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_sync_post_blocks_loopback_by_default - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_sync_post_allows_configured_host - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/test_main.py::test_dualstack_socket_disables_ipv6_only_when_supported - PermissionError: [Errno 1] Operation not permitted (while attempting to bin...
6 failed, 3969 passed, 16 skipped in 178.96s (0:02:58)</pre>

python313Packages.fpdf2
<pre>    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/errors/test_FPDF_errors.py::test_encoding_exception - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_init - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_arabic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_latin_only - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_recommended_fonts_for_script_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_font_recommendation_for_text - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_list_available_unicode_fonts - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_unicode_font_recommendation - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_arabic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_no_script - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_unicode_font_manager_with_real_fonts - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_script_detection_accuracy - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/html/test_html.py::test_bulleted_paragraphs - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
= 15 failed, 2425 passed, 2 skipped, 4 deselected, 1 xfailed, 18 warnings in 54.15s =</pre>
