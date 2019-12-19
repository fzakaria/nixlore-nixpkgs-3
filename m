From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: run make install in parallel
Date: Thu, 19 Dec 2019 15:43:04 +0000
Message-ID: <75696.c567542911@nixpkgs.nixlore.dev>
In-Reply-To: <75696@nixpkgs.nixlore.dev>
References: <75696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75696#issuecomment-567542911
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it builds at least dtbs, and also does some compression e.g. of kernel modules. Running 64 xz's in parallel is going to be faster than running them in series :D
