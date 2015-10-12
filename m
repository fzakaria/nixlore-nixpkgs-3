From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroot-env: simplify, clean directories structure
Date: Mon, 12 Oct 2015 14:39:24 +0000
Message-ID: <10320.c147416329@nixpkgs.nixlore.dev>
In-Reply-To: <10320@nixpkgs.nixlore.dev>
References: <10320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10320#issuecomment-147416329
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor bikeshedding -- I check if `multiPkgs` is set to `null` instead of using separate `multiBuild` option now.
