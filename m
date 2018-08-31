From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.3.1 -> 1.4.1
Date: Fri, 31 Aug 2018 12:09:45 +0000
Message-ID: <45814.c417644638@nixpkgs.nixlore.dev>
In-Reply-To: <45814@nixpkgs.nixlore.dev>
References: <45814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45814#issuecomment-417644638
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks libreoffice: https://hydra.nixos.org/build/80514050
Reverted in 865301fb8226944a899aa817ff355d0a8d065182
