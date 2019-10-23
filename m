From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Wed, 23 Oct 2019 10:14:56 +0000
Message-ID: <5071.c545373105@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-545373105
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that without `xwayland` explicitly installed `firefox-wayland` will not work.

@primeos 

Try to set the following in your `$XDG_CONFIG_HOME/sway/config`:
```
xwayland disable
```

Tell me if it works
