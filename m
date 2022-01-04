From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 12:06:28 +0000
Message-ID: <78880.c1004752723@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004752723
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found something funny in my home directory `.config`, which is created by my nix configuration because it's read only:

At `~/.config/speech-dispatcher/speechd.conf`

```
DefaultModule espeak-ng-ng
```
