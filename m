From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIX_SSL_CERT_FILE with mercurial (hg) on MacOS
Date: Fri, 04 Aug 2017 08:10:19 +0000
Message-ID: <27928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27928
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_opening a new issue for https://github.com/NixOS/nix/issues/921#issuecomment-320059299 from @xpe, and moved away from https://github.com/NixOS/nix/issues/1501_

**Original content:**

I think I might be facing a related problem. I'm using a recently updated macOS Nix installation with Nix-installed version of Mercurial (hg) and I'm getting this error:

hg clone https://bitbucket.org/eigen/eigen/
abort: could not find web.cacerts: /etc/ssl/certs/ca-certificates.crt

echo $NIX_SSL_CERT_FILE
/Users/xpe/.nix-profile/etc/ssl/certs/ca-bundle.crt

I'm using macOS 10.12.6 with nix-env (Nix) 1.11.13.

What should I try to diagnose, debug, and fix or workaround?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27928
