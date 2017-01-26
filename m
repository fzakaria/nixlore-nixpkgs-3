From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 08:58:44 +0000
Message-ID: <16654.c275337847@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275337847
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, even on current branch `/var/permissions-wrappers` isn't created, so I get:

```
setting up /etc...
cp: cannot create regular file '/var/permissions-wrappers/ping': No such file or directory
chmod: cannot access '/var/permissions-wrappers/ping': No such file or directory
chown: cannot access '/var/permissions-wrappers/ping': No such file or directory
```

also no, not on my laptop, on a new 2GB digital ocean machine with `nixos-infect`.
