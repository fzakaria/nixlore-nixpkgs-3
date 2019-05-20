From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint: added a fork for Lenovo ThinkPad
Date: Mon, 20 May 2019 06:36:59 +0000
Message-ID: <61546.c493856529@nixpkgs.nixlore.dev>
In-Reply-To: <61546@nixpkgs.nixlore.dev>
References: <61546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61546#issuecomment-493856529
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Are Nix expressions lazily evaluated? If not, you're fetching both sources instead of only the right one.
