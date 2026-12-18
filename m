From: "AhmedAmrNabil" <AhmedAmrNabil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: fix autostart path for xdg-autostart file
Date: Fri, 18 Dec 2026 20:33:46 +0000
Message-ID: <604378.c7852592627@nixpkgs.nixlore.dev>
In-Reply-To: <604378@nixpkgs.nixlore.dev>
References: <604378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604378#issuecomment-7852592627
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604378`
Commit: `0e1fa700cb2df6cdfaa975608d8af861274d7d55`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- openrgb
- openrgb-with-all-plugins

---

openrgb
<pre>wrapping Qt applications in /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/bin /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/sbin /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/libexec /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/Applications
wrapping /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/bin/openrgb
shrinking RPATHs of ELF executables and libraries in /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1
shrinking /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/bin/.openrgb-wrapped
shrinking /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/bin/openrgb
checking for references to /build/ in /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1...
patching script interpreter paths in /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1
stripping (with command strip and flags -S -p) in /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/lib /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/bin
autoFixElfFiles: using addDriverRunpath to fix /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/bin/.openrgb-wrapped
autoFixElfFiles: using addDriverRunpath to fix /nix/store/9pymzikb639jkapawq6s6z2dlsfncbhm-openrgb-1.1/bin/openrgb
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing udevCheckPhase

1 udev rules files have been checked.
  Success: 1
  Fail:    0
Finished udevCheckPhase
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>
