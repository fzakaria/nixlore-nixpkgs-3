From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [git] pick `ssh` from `$PATH` instead of hardcoding our own (less featureful) one
Date: Fri, 22 Jan 2021 01:12:52 +0000
Message-ID: <58132.c765046157@nixpkgs.nixlore.dev>
In-Reply-To: <58132@nixpkgs.nixlore.dev>
References: <58132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58132#issuecomment-765046157
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a12l what does `which git` and `which ssh` say on your system?

```
$ which git
/home/ao/.nix-profile/bin/git

$ which ssh
/usr/bin/ssh
```

I still got the problem on Fedora 33. Your suggestoin to set `$GIT_SSH` to `/usr/bin/ssh` in `~/.bash_profile` works great!
