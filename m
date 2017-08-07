From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance unable to save gtk2 settings
Date: Mon, 07 Aug 2017 18:27:07 +0000
Message-ID: <26909.c320742683@nixpkgs.nixlore.dev>
In-Reply-To: <26909@nixpkgs.nixlore.dev>
References: <26909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26909#issuecomment-320742683
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nobabs27 only workaround I'm aware of at the moment is reverting back to 0.6.2 :/

As for themes not appearing - how did you install those? System-wide via configuration.nix or into your user's profile? Also what does:

```
$ echo $GTK_DATA_PREFIX
```

say for you when ran in terminal.
