From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: add opensresolv
Date: Tue, 25 Feb 2014 18:51:59 +0000
Message-ID: <1828.c36043386@nixpkgs.nixlore.dev>
In-Reply-To: <1828@nixpkgs.nixlore.dev>
References: <1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1828#issuecomment-36043386
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to add: I looked at the code, and we don't need `dns=dnsmasq` here, just the correct executable name.
