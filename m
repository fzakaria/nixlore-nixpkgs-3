From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-lurch: init at 0.6.7
Date: Sat, 19 May 2018 21:49:26 +0000
Message-ID: <40795.c390434949@nixpkgs.nixlore.dev>
In-Reply-To: <40795@nixpkgs.nixlore.dev>
References: <40795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40795#issuecomment-390434949
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add plugin, add `pidgin` as follows:

```
environment.systemPackages = with pkgs; [
    (pidgin.override { plugins = [ purple-lurch]; })
];
```
