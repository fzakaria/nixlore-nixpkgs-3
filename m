From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak: p11-kit path patchery should use `dev` output, that's where /bin/p11-kit is
Date: Tue, 18 Feb 2020 16:40:39 +0000
Message-ID: <80452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80452
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For "reasons" I can't easily make a PR fixing this, but it should be easy if anyone takes a look :).

The path to a `p11-kit` binary is patched in, but the path used is invalid because it's not the right output.

I'll fix eventually but may not have a chance soon, hence filing this issue :innocent:.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80452
