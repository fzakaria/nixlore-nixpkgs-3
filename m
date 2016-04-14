From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A simple command to wrap any folder as a nix channel
Date: Thu, 14 Apr 2016 18:04:43 +0000
Message-ID: <14698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14698
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nix-channel expects a URI to a resource containing 2 things. A `nixexprs.tar.xz` and a file `binary-cache-url`.

There doesn't seem to be a `nix-*` command that can easily and automatically take any nix expression folder or expression and wrapping it up, satisfying the channel format.

I reckon such a command would be quite useful. And especially since nix-channel can use `file://` protocol for local filesystem. This would make custom channels super easy to create.

I would also prefer nix-channel to verify the signature of the channel assuming I have it available with already.

I'll be looking to create this command just using bash script. But this might be useful to integrate into the existing nix utilities. In which case will require C++ instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14698
