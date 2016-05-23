From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Mon, 23 May 2016 06:57:59 +0000
Message-ID: <15361.c220901184@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-220901184
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in the top message, transmission broke after 15.09 -> 16.03 upgrade.
After the first chown it appeared to work, but quickly was broken again.
After nixos-rebuild and the second chown, it works now, and I downloaded a torrent and resumed old downloads.
