From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.publicsuffixlist: 1.1.2.20261220 -> 1.1.2.20261224
Date: Fri, 25 Dec 2026 09:34:14 +0000
Message-ID: <607148.c8062404834@nixpkgs.nixlore.dev>
In-Reply-To: <607148@nixpkgs.nixlore.dev>
References: <607148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607148#issuecomment-8062404834
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607148`
Commit: `90c6533f64b6e2ca6f6fa72f0073b9ea337a843b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pretalx

  ✅ 6 packages built:

- python314Packages.publicsuffixlist
- python315Packages.publicsuffixlist
- trustymail
- shelfmark
- python314Packages.checkdmarc
- parsedmarc (python314Packages.parsedmarc)

---

pretalx
<pre>adding &#x27;pretalx/submission/validators/track.py&#x27;
adding &#x27;pretalx/submission/validators/type.py&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/METADATA&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/WHEEL&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/top_level.txt&#x27;
adding &#x27;pretalx-2026.2.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretalx-2026.2.1-py3-none-any.whl
Finished creating a wheel...
~/source/dist ~/source
Unpacking to: unpacked/pretalx-2026.2.1...OK
Repacking wheel as ./pretalx-2026.2.1-py3-none-any.whl...OK
~/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretalx-2026.2.1-py3-none-any.whl
  - urllib3~=2.7.0 not satisfied by version 2.8.0</pre>
