From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfetto: 59.2 -> 60.0
Date: Mon, 21 Dec 2026 18:02:10 +0000
Message-ID: <605626.c7921701639@nixpkgs.nixlore.dev>
In-Reply-To: <605626@nixpkgs.nixlore.dev>
References: <605626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605626#issuecomment-7921701639
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605626`
Commit: `593232c71369b79f371999bdd2dda8958ead0a7b`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- perfetto-sdk

  ✅ 1 package built:

- perfetto

---

perfetto-sdk
<pre>[615/616] link libperfetto_client_experimental.a
[616/616] link libperfetto_client_experimental.a
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-13718-459447688/source/tools/gen_amalgamated&quot;, line 826, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/var/nix/builds/nix-13718-459447688/source/tools/gen_amalgamated&quot;, line 813, in main
    generate_sdk(sdk[&#x27;targets&#x27;], sdk[&#x27;output&#x27;], args, out,
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                 sdk[&#x27;header_preamble&#x27;], sdk[&#x27;source_preamble&#x27;],
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                 sdk[&#x27;header_filter&#x27;])
                 ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/var/nix/builds/nix-13718-459447688/source/tools/gen_amalgamated&quot;, line 664, in generate_sdk
    source_deps = gn_utils.compute_source_dependencies(out,
                                                       args.system_buildtools)
  File &quot;/nix/var/nix/builds/nix-13718-459447688/source/tools/gn_utils.py&quot;, line 215, in compute_source_dependencies
    assert os.path.splitext(line)[1] in [&#x27;.c&#x27;, &#x27;.cc&#x27;, &#x27;.cpp&#x27;, &#x27;.S&#x27;]
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError</pre>
