From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 20:16:18 +0000
Message-ID: <26094.c304112289@nixpkgs.nixlore.dev>
In-Reply-To: <26094@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#issuecomment-304112289
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and the module is using the upstream gpg-agent units now, so we have socket activation if SSH is not enabled! :beers:
