From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 18:23:45 +0000
Message-ID: <45058.c413289535@nixpkgs.nixlore.dev>
In-Reply-To: <45058@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#issuecomment-413289535
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original code checked for existence of the directory used for generating the caches, can we make sure that the generators work even with the directory possibly missing?
