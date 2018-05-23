From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: 1.11 -> 1.12
Date: Wed, 23 May 2018 03:42:57 +0000
Message-ID: <40955.c391210805@nixpkgs.nixlore.dev>
In-Reply-To: <40955@nixpkgs.nixlore.dev>
References: <40955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40955#issuecomment-391210805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40955&attempt_id=53772424-97d4-46a8-9cd1-7b876be50cc1)

Attempted: redshift

Partial log (click to expand)
```
  CC       a11y/libgtk_3_la-gtktextcellaccessible.lo
  CC       a11y/libgtk_3_la-gtktextviewaccessible.lo
  CC       a11y/libgtk_3_la-gtktogglebuttonaccessible.lo
  CC       a11y/libgtk_3_la-gtktoplevelaccessible.lo
  CC       a11y/libgtk_3_la-gtktreeviewaccessible.lo
  CC       a11y/libgtk_3_la-gtkwidgetaccessible.lo
building of '/nix/store/0aaxagkbpjwk27wrxalwzd1783lljmdh-gtk+3-3.22.29.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/nzrhq1b126nrssm48s2ypiycinlm0iik-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r6s87kqlbx0xfxq6jf77fk6s093ca95x-redshift-1.12.drv': 2 dependencies couldn't be built
error: build of '/nix/store/r6s87kqlbx0xfxq6jf77fk6s093ca95x-redshift-1.12.drv' failed
```
