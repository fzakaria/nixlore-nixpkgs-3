From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniroute: 3.8.55 -> 3.8.56
Date: Tue, 29 Dec 2026 11:33:09 +0000
Message-ID: <608799.c8184080987@nixpkgs.nixlore.dev>
In-Reply-To: <608799@nixpkgs.nixlore.dev>
References: <608799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608799#issuecomment-8184080987
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now noticed that the npm deps derivation is now 3.3 GB big. This might mean the build fails on hydra and has to be run locally.
