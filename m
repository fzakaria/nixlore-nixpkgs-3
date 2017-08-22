From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maxx: init at 1.1.0
Date: Tue, 22 Aug 2017 15:22:37 +0000
Message-ID: <27096.c324060858@nixpkgs.nixlore.dev>
In-Reply-To: <27096@nixpkgs.nixlore.dev>
References: <27096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27096#issuecomment-324060858
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The package has been updated to work on other distros in addition to NixOS. However, this link  need to be created manually there:
```
ln -s /nix/<maxx-package>/opt/MaXX /opt/
```
Is it possible to create it automatically somehow? In NixOS I just use `system.activationScripts.setup-maxx` in module.
