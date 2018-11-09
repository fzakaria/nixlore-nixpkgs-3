From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd: disable by default
Date: Fri, 09 Nov 2018 22:16:29 +0000
Message-ID: <50042.c437512038@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042#issuecomment-437512038
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative to nscd would be great. Sometimes it will increase startup times slightly due to this hack blocking:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/system/nscd.nix#L79-L86
