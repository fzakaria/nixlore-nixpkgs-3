From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add aliases sub-option for virtual hosts
Date: Mon, 24 Sep 2018 07:02:17 +0000
Message-ID: <47224.c423890260@nixpkgs.nixlore.dev>
In-Reply-To: <47224@nixpkgs.nixlore.dev>
References: <47224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47224#issuecomment-423890260
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably rename to `serverAliases`, it will be then consistent with Nginx and Apache httpd. You may even copy description from there.

https://nixos.org/nixos/options.html#nginx+serveraliases
https://nixos.org/nixos/options.html#httpd+serveraliases
