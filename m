From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 12:10:36 +0000
Message-ID: <78880.c1004755457@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004755457
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe to `espeak-ng-ng`:

```
> spd-say -o espeak-ng-ng -L 
Failed to get voice list.
```

Maybe this line is the culprit:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/speechd/default.nix#L111
