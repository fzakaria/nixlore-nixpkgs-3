From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e2fsprogs 1.45.2 transient failures
Date: Fri, 23 Aug 2019 17:05:19 +0000
Message-ID: <65471.c524390720@nixpkgs.nixlore.dev>
In-Reply-To: <65471@nixpkgs.nixlore.dev>
References: <65471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65471#issuecomment-524390720
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to fail consistently on zfs for me, but work if I mount a tmpfs to /tmp.
