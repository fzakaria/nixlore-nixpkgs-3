From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Tue, 05 Apr 2016 13:54:16 +0000
Message-ID: <14454.c205815658@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205815658
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am just building Java projects, so I really don't care as long as Gradle works. I am wondering if we should document something somewhere if we decide not to add to `LD_LIBRARY_PATH` because right now it does seem as if it simply does not work in some cases.
