From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: add opensresolv
Date: Thu, 27 Feb 2014 12:37:36 +0000
Message-ID: <1828.c36237549@nixpkgs.nixlore.dev>
In-Reply-To: <1828@nixpkgs.nixlore.dev>
References: <1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1828#issuecomment-36237549
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that NixOS absolutely requires nscd to provide NSS modules to the rest of the system. Without it, every program would need to have the NSS modules in their LD_LIBRARY_PATH.
