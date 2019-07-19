From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2midi: 0.3.7 -> 0.3.9.1
Date: Fri, 19 Jul 2019 16:48:35 +0000
Message-ID: <64993.c513298705@nixpkgs.nixlore.dev>
In-Reply-To: <64993@nixpkgs.nixlore.dev>
References: <64993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64993#issuecomment-513298705
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wanted to do that you could just have an attribute in `all-packages.nix` that overrides the python version.

```
video2midi-python2 = video2midi.override { python3 = python; };
```

but for an application I'd think that would be unneeded.
