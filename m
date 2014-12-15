From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build master on NixOS
Date: Mon, 15 Dec 2014 16:32:49 +0000
Message-ID: <5335.c67021734@nixpkgs.nixlore.dev>
In-Reply-To: <5335@nixpkgs.nixlore.dev>
References: <5335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-67021734
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, starting `nscd` in Arch. If `nscd` is running, Glibc will do DNS lookups with nscd instead of loading NSS modules itself.
