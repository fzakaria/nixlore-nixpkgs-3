From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.chevron: init at 0.13.1
Date: Mon, 08 Apr 2019 04:50:35 +0000
Message-ID: <59088.c480682439@nixpkgs.nixlore.dev>
In-Reply-To: <59088@nixpkgs.nixlore.dev>
References: <59088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59088#issuecomment-480682439
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests did run for me as is:

```
running install tests
running test
running egg_info
writing chevron.egg-info/PKG-INFO
writing top-level names to chevron.egg-info/top_level.txt
writing dependency_links to chevron.egg-info/dependency_links.txt
writing entry points to chevron.egg-info/entry_points.txt
reading manifest file 'chevron.egg-info/SOURCES.txt'
writing manifest file 'chevron.egg-info/SOURCES.txt'
running build_ext
test_bad_set_delimiter_tag (test_spec.ExpandedCoverage) ... ok
test_callable_1 (test_spec.ExpandedCoverage) ... ok
test_callable_2 (test_spec.ExpandedCoverage) ... ok
test_callable_3 (test_spec.ExpandedCoverage)
Test generating some data within the function ... ok
test_closing_tag_only (test_spec.ExpandedCoverage) ... ok
test_complex (test_spec.ExpandedCoverage) ... ok
test_current_line_rest (test_spec.ExpandedCoverage) ... ok
test_falsy (test_spec.ExpandedCoverage) ... ok
test_inverted_coercion (test_spec.ExpandedCoverage) ... ok
test_listed_data (test_spec.ExpandedCoverage) ... ok
test_main (test_spec.ExpandedCoverage) ... ok
test_nest_loops_with_same_key (test_spec.ExpandedCoverage) ... ok
test_no_opening_tag (test_spec.ExpandedCoverage) ... ok
test_recursion (test_spec.ExpandedCoverage) ... ok
test_unclosed_sections (test_spec.ExpandedCoverage) ... ok
test_unicode_basic (test_spec.ExpandedCoverage) ... ok
test_unicode_inside_list (test_spec.ExpandedCoverage) ... ok
test_unicode_partial (test_spec.ExpandedCoverage) ... ok
test_unicode_variable (test_spec.ExpandedCoverage) ... ok

----------------------------------------------------------------------
Ran 19 tests in 0.005s

OK
```
