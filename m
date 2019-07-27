From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Sat, 27 Jul 2019 20:30:16 +0000
Message-ID: <65469.c515711480@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-515711480
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix the build: https://github.com/NixOS/nixpkgs/commit/076186a50daa3d5b0cd1c83e3366a74c63c3d045

Also a nitpick: please use fetchpatch for patches which exist elsewhere on the internet.
