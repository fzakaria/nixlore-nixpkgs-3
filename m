From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Owncloud
Date: Wed, 21 Jan 2015 09:58:16 +0000
Message-ID: <5869.c70811385@nixpkgs.nixlore.dev>
In-Reply-To: <5869@nixpkgs.nixlore.dev>
References: <5869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5869#issuecomment-70811385
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out httpd module doesn't have ways to write such documentation. TBH, it should be converted to the nixos modules api we use everywhere.

Put docs _somewhere_ and let's merge this. If you have the will, add ability for documentation to extra services to httpd
