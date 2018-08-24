From: "abhi18av" <abhi18av@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Powershell
Date: Fri, 24 Aug 2018 08:28:37 +0000
Message-ID: <36269.c415690649@nixpkgs.nixlore.dev>
In-Reply-To: <36269@nixpkgs.nixlore.dev>
References: <36269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36269#issuecomment-415690649
X-GitHub-Login: abhi18av
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Hey, I tried this but there's an error still 

```
[vagrant@nixos:~]$ nix-shell -p powershell --command 'pwsh'
error: undefined variable 'powershell' at (string):1:94
(use '--show-trace' to show detailed location information)

```

Is there any other way I could get it to work ?
