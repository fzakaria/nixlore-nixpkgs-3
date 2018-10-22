From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] mu: fix build for `withMug = true`
Date: Mon, 22 Oct 2018 20:04:19 +0000
Message-ID: <48830.c431962992@nixpkgs.nixlore.dev>
In-Reply-To: <48830@nixpkgs.nixlore.dev>
References: <48830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48830#issuecomment-431962992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48830&attempt_id=9bbbc2bb-2b98-461c-9fc3-a860c58383bf)

Attempted: mu

Partial log (click to expand)
```
these paths will be fetched (1.24 MiB download, 5.03 MiB unpacked):
  /nix/store/3kq2xvhklar4ms0hjcmg6fdj473grcd0-gmime-2.6.23
  /nix/store/4dqaw3wnjzfzkz53y3xd8a2j13c0bgdi-mu-1.0
  /nix/store/pcf1allmzcnmk0sfra17hs7p954idp5h-xapian-1.4.7
copying path '/nix/store/3kq2xvhklar4ms0hjcmg6fdj473grcd0-gmime-2.6.23' from 'https://cache.nixos.org'...
copying path '/nix/store/pcf1allmzcnmk0sfra17hs7p954idp5h-xapian-1.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/4dqaw3wnjzfzkz53y3xd8a2j13c0bgdi-mu-1.0' from 'https://cache.nixos.org'...
/nix/store/4dqaw3wnjzfzkz53y3xd8a2j13c0bgdi-mu-1.0
```
