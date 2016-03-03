From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a command_not_found_handler for zsh
Date: Thu, 03 Mar 2016 23:21:02 +0000
Message-ID: <13608.c192016635@nixpkgs.nixlore.dev>
In-Reply-To: <13608@nixpkgs.nixlore.dev>
References: <13608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13608#issuecomment-192016635
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What fills this `programs.sqlite`?
I simply have no entry for `sox`, when I look into it.

```
sqlite> select package from Programs where name = 'sox';
```
