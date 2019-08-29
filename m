From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 12.2.7 -> 14.2.1
Date: Thu, 29 Aug 2019 12:38:15 +0000
Message-ID: <65470.c526165782@nixpkgs.nixlore.dev>
In-Reply-To: <65470@nixpkgs.nixlore.dev>
References: <65470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65470#issuecomment-526165782
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added 3 new commits, including test fixes and rel note text. also, rebased with master. But after the rebase, ceph doesn't build anymore; because: https://github.com/NixOS/nixpkgs/pull/67676 . Don't have time to try and upgrade kinetic-cpp-client today.
