From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: #64340 building python wheels in non-standard store
Date: Fri, 05 Jul 2019 22:26:06 +0000
Message-ID: <64351.c508873131@nixpkgs.nixlore.dev>
In-Reply-To: <64351@nixpkgs.nixlore.dev>
References: <64351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64351#issuecomment-508873131
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just use `cp "$src" "dist/$(stripHash "$src")"`?
