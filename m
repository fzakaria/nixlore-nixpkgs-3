From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: add shaderc sources for vulkan build
Date: Sat, 26 Dec 2026 09:24:35 +0000
Message-ID: <605331.c8089657000@nixpkgs.nixlore.dev>
In-Reply-To: <605331@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#issuecomment-8089657000
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched to the nixpkgs sources, which also drops the update.sh changes, and added python3 for cross builds.

Indeed, nixpkgs is usually up-to-date, so it's good to get it from nixpkgs. However, shaderc has no maintainers, and r-ryantm's PR from Apr 28 (#514263) is still open. Therefore, I decided to add myself as a maintainer in #607560.

I don't have a commit bit, so it would be great to have a committer as a co-maintainer. @marcin-serwin @booxter, would either of you like to join me?
