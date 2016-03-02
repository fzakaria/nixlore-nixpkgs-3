From: "afranchuk" <afranchuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: add package and service to nixos
Date: Wed, 02 Mar 2016 14:46:01 +0000
Message-ID: <13412.c191265966@nixpkgs.nixlore.dev>
In-Reply-To: <13412@nixpkgs.nixlore.dev>
References: <13412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13412#issuecomment-191265966
X-GitHub-Login: afranchuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops. I didn't realize the build was auto-detecting the init system. It should be fixed now. (I used `nix.useChroot` to verify).
