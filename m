From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fly: 6.0.0 -> 6.1.0
Date: Fri, 15 May 2020 13:02:46 +0000
Message-ID: <87885.r412627871@nixpkgs.nixlore.dev>
In-Reply-To: <87885@nixpkgs.nixlore.dev>
References: <87885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87885#pullrequestreview-412627871
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64, NixOS
- [x] executables tested on x86_64, NixOS
- [x] all depending packages build

##### Possible improvements

none

##### Comments

Now it's all good! :)

I checked execution of `fly` on its own and the completion functionality specifically both in `zsh` and `bash` like that:
```zsh
source <(fly completion --shell zsh)
fly <TAB>
```
and I get a nice list of commands as completions.

Reviewed-by: milibopp <milibopp@users.noreply.github.com>
