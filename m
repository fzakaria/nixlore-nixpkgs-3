From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: python2 -> python3
Date: Tue, 05 Nov 2019 04:08:19 +0000
Message-ID: <72813.c549654723@nixpkgs.nixlore.dev>
In-Reply-To: <72813@nixpkgs.nixlore.dev>
References: <72813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72813#issuecomment-549654723
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built it via nix-review, `kicad` crashes on "open project" with
```
(kicad:13351): GLib-GIO-ERROR **: 05:06:23.908: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

Also, you're aware pkgs/top-level/all-packages.nix calls kicad with `wxGTK = wxGTK30;`?
