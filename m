From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libreswan: use /etc/ipsec.conf as config
Date: Sat, 13 Oct 2018 17:36:41 +0000
Message-ID: <48029.c429560609@nixpkgs.nixlore.dev>
In-Reply-To: <48029@nixpkgs.nixlore.dev>
References: <48029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48029#issuecomment-429560609
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use `environment.etc."ipsec.conf"`. That creates a in /etc to the store path.
