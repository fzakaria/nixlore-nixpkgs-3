From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Wed, 20 Nov 2019 12:08:04 +0000
Message-ID: <23018.c555976533@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-555976533
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderslundstedt, that only works for me if the shell is zsh:
```
$ bash -c ./script.sh
Hello world!

$ zsh -c ./script.sh
Called with ./script.sh
Hello world!
```
