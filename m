From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] users-groups module: use `buildEnv` in per-user profiles
Date: Tue, 25 Jul 2023 09:24:12 +0000
Message-ID: <31283.c1649455143@nixpkgs.nixlore.dev>
In-Reply-To: <31283@nixpkgs.nixlore.dev>
References: <31283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31283#issuecomment-1649455143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the reasoning for applying `system.path.postBuild` to user environments instead of just the system path?
