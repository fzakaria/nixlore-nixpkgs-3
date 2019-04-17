From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: re-enable stripping in cross builds
Date: Wed, 17 Apr 2019 18:14:54 +0000
Message-ID: <59787.c484203281@nixpkgs.nixlore.dev>
In-Reply-To: <59787@nixpkgs.nixlore.dev>
References: <59787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59787#issuecomment-484203281
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it will fix #58981. That one will likely require #58606 to be merged as well to split libgcc_s.
