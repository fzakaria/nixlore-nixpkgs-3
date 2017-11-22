From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: make dependencies' source writable
Date: Wed, 22 Nov 2017 03:41:51 +0000
Message-ID: <31912.c346234491@nixpkgs.nixlore.dev>
In-Reply-To: <31912@nixpkgs.nixlore.dev>
References: <31912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31912#issuecomment-346234491
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it generates code in its own installation directory? 😕

No, it generates code in its *source* directory.
