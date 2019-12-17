From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway not listed in SDDM sessions
Date: Tue, 17 Dec 2019 00:32:07 +0000
Message-ID: <75793.c566316173@nixpkgs.nixlore.dev>
In-Reply-To: <75793@nixpkgs.nixlore.dev>
References: <75793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75793#issuecomment-566316173
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like it might be time to add another option to nixos:

```
services.wayland = {
   ...
};
```
