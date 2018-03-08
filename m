From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: build with gcc6
Date: Thu, 08 Mar 2018 22:20:51 +0000
Message-ID: <36515.c371644561@nixpkgs.nixlore.dev>
In-Reply-To: <36515@nixpkgs.nixlore.dev>
References: <36515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36515#issuecomment-371644561
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on darwin was broken since Feb 16 (https://hydra.nixos.org/build/69365537). 
With this change it still fails but for what looks like a different reason. 
So should we merge this anyway and fix darwin later?
