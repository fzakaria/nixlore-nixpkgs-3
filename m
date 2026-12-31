From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.8 -> 3.8b
Date: Thu, 31 Dec 2026 02:28:53 +0000
Message-ID: <599888.c8241846456@nixpkgs.nixlore.dev>
In-Reply-To: <599888@nixpkgs.nixlore.dev>
References: <599888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599888#issuecomment-8241846456
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599888`
Commit: `a2e0e35726cc3e81e4cd7b948e9030a6c9bb2856`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- arsenal

  ✅ 21 packages built:

- airgeddon
- byobu
- germinal
- gwq
- hollywood
- hostmux
- overmind
- python314Packages.libtmux
- python314Packages.presenterm-export
- python315Packages.libtmux
- smux
- tmpi
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.search-panes
- tmuxPlugins.tmux-window-name
- tmuxp
- vimPlugins.cmp-tmux
- wemux

---

arsenal
<pre>Executing versionCheckPhase
Successfully managed to find version 1.2.7 in the output of the command /nix/store/90i05n7f5nlphnh5inxhq0hy7zrwf347-arsenal-1.2.7/bin/arsenal --version
arsenal (version 1.2.7)
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: arsenal
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for arsenal
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>
