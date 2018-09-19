From: "sheyll" <sheyll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Wed, 19 Sep 2018 22:04:09 +0000
Message-ID: <32580.c422974094@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-422974094
X-GitHub-Login: sheyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much! This works, I only had to add double quotes:

```nix
{
environment.variables.WEBKIT_DISABLE_COMPOSITING_MODE = "1";
}
```
