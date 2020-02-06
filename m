From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: fix build on darwin: patch is already in upstream
Date: Thu, 06 Feb 2020 23:44:25 +0000
Message-ID: <79393.c583166220@nixpkgs.nixlore.dev>
In-Reply-To: <79393@nixpkgs.nixlore.dev>
References: <79393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79393#issuecomment-583166220
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, I remember when I made that patch. LGTM, but you need to target this PR to staging with `git rebase --onto`
