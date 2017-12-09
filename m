From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our current (after-staging-merge) lacks CC environment variable for the gcc variety
Date: Sat, 09 Dec 2017 12:44:54 +0000
Message-ID: <4997.c350459348@nixpkgs.nixlore.dev>
In-Reply-To: <4997@nixpkgs.nixlore.dev>
References: <4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4997#issuecomment-350459348
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ledettwy this is only during nix builds not in your normal shell:
```
$ nix-shell -A hello '<nixpkgs>'    

[nix-shell:~]$ echo $CC
gcc
```
