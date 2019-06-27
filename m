From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks-libev: enable firewall ports
Date: Thu, 27 Jun 2019 15:21:49 +0000
Message-ID: <58649.c506391892@nixpkgs.nixlore.dev>
In-Reply-To: <58649@nixpkgs.nixlore.dev>
References: <58649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58649#issuecomment-506391892
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be that I'm missing something here, but this opens those ports by default right? The [manual](https://nixos.org/nixpkgs/manual/#reviewing-contributions-new-modules) says:

> enabling a module should not open firewall ports by default
