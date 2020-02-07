From: "agateblue" <agateblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Fri, 07 Feb 2020 08:34:22 +0000
Message-ID: <67465.c583287638@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-583287638
X-GitHub-Login: agateblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've tried using the unstable channel, with the same result.

@alyssais this is the output of my latest attempt, run with:

```
sudo PATH="$PATH" NIX_PATH="$NIX_PATH" strace -f -o /tmp/strace_output.txt `which nixos-install` --root /mnt
```

[strace_output.txt](https://github.com/NixOS/nixpkgs/files/4169726/strace_output.txt)

EDIT: since I reproduce the issue reliably, I'm open to experimenting/posting more debug logs, feel free to ask anything :D
