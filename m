From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: httpie: support additional auth plugins
Date: Tue, 30 Jan 2018 09:43:24 +0000
Message-ID: <34412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34412
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
httpie has some quite useful [additional auth plugins](https://github.com/jakubroztocil/httpie#105auth-plugins) for things like HMAC, oAuth and JWTAuth, which don't come with httpie by default, but are normally distributed via PyPI.
I'd suggest to add those to nixpkgs too, and extend the httpie expression to also add those plugins in case some featureFlags are set.

/cc @antono, @relrod, @schneefux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34412
