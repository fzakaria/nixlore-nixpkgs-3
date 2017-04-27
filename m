From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: 4.6.0 -> 4.6.2
Date: Thu, 27 Apr 2017 19:23:30 +0000
Message-ID: <25221.c297814149@nixpkgs.nixlore.dev>
In-Reply-To: <25221@nixpkgs.nixlore.dev>
References: <25221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25221#issuecomment-297814149
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean building for Xcode? Darwin? We don't really use Xcode anywhere in Nix today, and if something depends on it, we try to prevent that.
