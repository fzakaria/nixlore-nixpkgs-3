From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing zsh completions
Date: Fri, 30 Dec 2016 16:05:58 +0000
Message-ID: <10572.c269788403@nixpkgs.nixlore.dev>
In-Reply-To: <10572@nixpkgs.nixlore.dev>
References: <10572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10572#issuecomment-269788403
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`manpath` seems to work on current NixOS unstable:

```
~ (master ⚡=) manpath
/home/.nix-profile/share/man:/run/current-system/sw/share/man
```

Closing this, please reopen if the issue still occurs.
