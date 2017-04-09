From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove duplicate `wrapperDir` PATH addition
Date: Sun, 09 Apr 2017 11:17:45 +0000
Message-ID: <24703.c292779609@nixpkgs.nixlore.dev>
In-Reply-To: <24703@nixpkgs.nixlore.dev>
References: <24703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24703#issuecomment-292779609
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij You should learn to recognize a superior force when you meet one. 

From 1996: http://www.fnal.gov/docs/products/bash/bashref.htm, we read:

```
If value is not given, the variable is assigned the null string. All values undergo tilde expansion, parameter and variable expansion, command substitution, arithmetic expansion, and quote removal (detailed below). If the variable has its `-i' attribute set (see the description of the declare builtin in section Bash Builtin Commands), then value is subject to arithmetic expansion even if the $((...)) syntax does not appear (see section Arithmetic Expansion). Word splitting is not performed, with the exception of "$@" as explained below. Filename expansion is not performed.
```

Sure, I know that bash semantics changes over time, but you are just using that to hide your mistake from other ignorant people who do not understand this is irrelevant in this case. 

I understand why autoconf does what it does; you apparently do not. I am not going to give another free lecture, btw.   

When will you figure out that it's better to just not say anything, because of the difficulty you have with producing true statements?
