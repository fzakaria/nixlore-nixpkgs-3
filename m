From: "stephenmw" <stephenmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash autocomplete is too clever
Date: Sat, 28 Mar 2015 21:06:27 +0000
Message-ID: <5369.c87304168@nixpkgs.nixlore.dev>
In-Reply-To: <5369@nixpkgs.nixlore.dev>
References: <5369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5369#issuecomment-87304168
X-GitHub-Login: stephenmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce on 14.12.550.1f14275

```
mkdir "foo bar" "foo xyzzy"
ls f[tab] -> ls foo\ 
ls foo\ b[tab] -> foo\ bar/
```
