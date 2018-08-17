From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: Add patch for stripping authkey whitespaces
Date: Fri, 17 Aug 2018 09:55:46 +0000
Message-ID: <45226.c413817532@nixpkgs.nixlore.dev>
In-Reply-To: <45226@nixpkgs.nixlore.dev>
References: <45226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45226#issuecomment-413817532
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer using fetchpatch to grab `https://github.com/cloudflare/cfssl/commit/19f5e98263fba05af65c56fd88fce18b958728a7.patch` rather than inlining it. :)
