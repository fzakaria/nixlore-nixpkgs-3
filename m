From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcat: 2.0.0 -> 3.0.0
Date: Sun, 21 May 2017 11:34:09 +0000
Message-ID: <16623.c302931120@nixpkgs.nixlore.dev>
In-Reply-To: <16623@nixpkgs.nixlore.dev>
References: <16623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16623#issuecomment-302931120
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people coming later, this worked for me on a Dell 9560:

```
hardware.opengl.extraPackages = [ pkgs.beignet ];
```
