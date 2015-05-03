From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Sun, 03 May 2015 18:45:36 +0000
Message-ID: <7669.c98520646@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98520646
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I see that with nix 1.8 and nix 1.9. 

@copumpkin 

```
 % sudo cat /root/.nix-channels
https://nixos.org/channels/nixos-unstable nixos
```

Don't worry about time - I can easily rebuild from git - but we really should document this issue as people can easily get stuck right now.
