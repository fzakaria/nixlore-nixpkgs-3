From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: remove local-fs.target, which was accidentially added to systemd 243
Date: Mon, 23 Sep 2019 08:38:45 +0000
Message-ID: <69253.c534007964@nixpkgs.nixlore.dev>
In-Reply-To: <69253@nixpkgs.nixlore.dev>
References: <69253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69253#issuecomment-534007964
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would put these two changes in separate pull requests. I have pushed a revert to the current systemd 243 branch: https://github.com/NixOS/systemd/commit/ccec67cab6c0fda85a1762eee7aeea422a0dc15e that we can backport to 19.09 as well.
In a second pull request you take the time to actually reduce the number of patches to a reasonable number. This is long-term, organizational change and there is no need to rush.
