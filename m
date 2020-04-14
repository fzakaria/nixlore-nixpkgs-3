From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/acme: Fix ordering of certificate requests (#81482)
Date: Tue, 14 Apr 2020 21:38:21 +0000
Message-ID: <85223.c613694598@nixpkgs.nixlore.dev>
In-Reply-To: <85223@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223#issuecomment-613694598
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man that also doesn't seem to be true. It seems to be there. Though  ACME support for apache httpd wasn't there yet in 19.09 so perhaps you're referring to the old situation before this was merged?

https://github.com/NixOS/nixpkgs/blob/600cfe6fc5f2e75550a0a155d8b2898bb21e98bc/nixos/modules/services/web-servers/apache-httpd/default.nix#L703
