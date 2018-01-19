From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Fri, 19 Jan 2018 16:23:02 +0000
Message-ID: <34042.c359015517@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359015517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ sudo --preserve-env su --preserve-environment -
# echo $XDG_RUNTIME_DIR
/run/user/1000
```
