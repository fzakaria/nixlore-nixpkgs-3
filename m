From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logstash isn't available on executable path
Date: Sat, 13 Feb 2016 22:33:12 +0000
Message-ID: <12966.c183766495@nixpkgs.nixlore.dev>
In-Reply-To: <12966@nixpkgs.nixlore.dev>
References: <12966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12966#issuecomment-183766495
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed by adding it to my configuration:

```
environment.systemPackages = with pkgs; [
    # ...
    logstash
];
```

```
> nixos-version
15.09.git.2090c60M (Dingo)
```
