From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Sun, 27 Sep 2026 19:11:19 +0000
Message-ID: <567590.c5858896887@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#issuecomment-5858896887
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927191119.T90yrozHaTloyCE8-GQSxCFIkuBZzj2VXc_J21MQAIc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567590`
Commit: `ccf6fe1c8f503b7333576e43f762a16a18e2fdb2`

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- mcp-atlassian
- python313Packages.pypac
- python314Packages.mcp-atlassian
- python314Packages.pypac
- python313Packages.mcp-atlassian

  ✅ 6 packages built:

- dukpy
- markdown-to-confluence
- python313Packages.dukpy
- python313Packages.markdown-to-confluence
- python314Packages.dukpy
- python314Packages.markdown-to-confluence

---

python313Packages.pypac
<pre>adding &#x27;pypac/os_settings.py&#x27;
adding &#x27;pypac/parser.py&#x27;
adding &#x27;pypac/parser_functions.py&#x27;
adding &#x27;pypac/parser_functions_ex.py&#x27;
adding &#x27;pypac/resolver.py&#x27;
adding &#x27;pypac/wpad.py&#x27;
adding &#x27;pypac-0.19.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;pypac-0.19.0.dist-info/METADATA&#x27;
adding &#x27;pypac-0.19.0.dist-info/WHEEL&#x27;
adding &#x27;pypac-0.19.0.dist-info/top_level.txt&#x27;
adding &#x27;pypac-0.19.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built pypac-0.19.0-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pypac-0.19.0-py2.py3-none-any.whl
  - pyobjc-framework-systemconfiguration not installed</pre>
