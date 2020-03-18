From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: Re-enable OpenMP. Fixes #59901.
Date: Wed, 18 Mar 2020 22:53:33 +0000
Message-ID: <82820.c600898409@nixpkgs.nixlore.dev>
In-Reply-To: <82820@nixpkgs.nixlore.dev>
References: <82820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82820#issuecomment-600898409
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played a bit with it, and I still get corrupted meshes.  This bug typically happens with large files, but unfortunately I can't reproduce it reliable.  Sometimes it works, sometimes it doesn't.  Here is a 150M STL file that triggers it almost every time: https://1drv.ms/u/s!Au1u53SHpLowjGhzY5Npp1DNAW6k?e=LYbvEk
