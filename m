From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurlBoot: remove cycles introduced by openssl_1_1 -> coreutils
Date: Fri, 30 Aug 2019 18:18:27 +0000
Message-ID: <67784.c526699575@nixpkgs.nixlore.dev>
In-Reply-To: <67784@nixpkgs.nixlore.dev>
References: <67784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67784#issuecomment-526699575
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, while this solves the recursive dependencies, I'm seeing some possible problems with the openssl build itself in this boot case. Maybe hold off for a bit.
