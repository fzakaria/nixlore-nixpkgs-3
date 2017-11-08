From: "taketwo" <taketwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpdas: init at 0.4.4
Date: Wed, 08 Nov 2017 16:45:36 +0000
Message-ID: <31398.c342878147@nixpkgs.nixlore.dev>
In-Reply-To: <31398@nixpkgs.nixlore.dev>
References: <31398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31398#issuecomment-342878147
X-GitHub-Login: taketwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that one of the Travis builds failed with:

```
error: attribute ‘taketwo’ missing, at /home/travis/build/NixOS/nixpkgs/pkgs/tools/audio/mpdas/default.nix:24:21
```

This is from the maintainer property in meta. Seems like I should add myself to [maintainers.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix), right? Should I make an extra commit or amend this one?
