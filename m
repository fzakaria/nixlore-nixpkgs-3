From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.karton-core: 6.1.2 -> 6.2.0
Date: Tue, 29 Dec 2026 22:39:43 +0000
Message-ID: <609138.c8202219916@nixpkgs.nixlore.dev>
In-Reply-To: <609138@nixpkgs.nixlore.dev>
References: <609138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609138#issuecomment-8202219916
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229223943.B0u8IwDV2cFz1LedQXbxS87qYeEPgC76QB52MfmFeOg@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609138`
Commit: `281d36c4c7bb9840b89c68ceef1ad54ed86635fd`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.karton-yaramatcher
- python314Packages.karton-dashboard

  ✅ 6 packages built:

- python314Packages.karton-core
- python314Packages.karton-asciimagic
- python314Packages.karton-mwdb-reporter
- python314Packages.karton-classifier
- python314Packages.karton-autoit-ripper
- python314Packages.karton-config-extractor

---

python314Packages.karton-yaramatcher
<pre>removing build/bdist.linux-x86_64/wheel
/build/source/dist /build/source
Unpacking to: unpacked/karton_yaramatcher-1.3.0...OK
Traceback (most recent call last):
  File &quot;&lt;frozen runpy&gt;&quot;, line 203, in _run_module_as_main
  File &quot;&lt;frozen runpy&gt;&quot;, line 88, in _run_code
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py&quot;, line 25, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py&quot;, line 21, in main
    sys.exit(cli_main())
             ~~~~~~~~^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py&quot;, line 167, in main
    args.func(args)
    ~~~~~~~~~^^^^^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py&quot;, line 22, in pack_f
    from .pack import pack
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/pack.py&quot;, line 9, in &lt;module&gt;
    from packaging.version import InvalidVersion, Version
ModuleNotFoundError: No module named &#x27;packaging&#x27;</pre>

python314Packages.karton-dashboard
<pre>removing build/bdist.linux-x86_64/wheel
/build/source/dist /build/source
Unpacking to: unpacked/karton_dashboard-1.7.0...OK
Traceback (most recent call last):
  File &quot;&lt;frozen runpy&gt;&quot;, line 203, in _run_module_as_main
  File &quot;&lt;frozen runpy&gt;&quot;, line 88, in _run_code
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py&quot;, line 25, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/__main__.py&quot;, line 21, in main
    sys.exit(cli_main())
             ~~~~~~~~^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py&quot;, line 167, in main
    args.func(args)
    ~~~~~~~~~^^^^^^
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/__init__.py&quot;, line 22, in pack_f
    from .pack import pack
  File &quot;/nix/store/cf5d0c5bi0w983rib8a89lqvjp2kik16-python3.14-wheel-0.48.0/lib/python3.14/site-packages/wheel/_commands/pack.py&quot;, line 9, in &lt;module&gt;
    from packaging.version import InvalidVersion, Version
ModuleNotFoundError: No module named &#x27;packaging&#x27;</pre>
