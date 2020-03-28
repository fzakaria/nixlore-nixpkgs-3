From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] samba: build with profiling enabled
Date: Sat, 28 Mar 2020 15:43:33 +0000
Message-ID: <82509.c605464531@nixpkgs.nixlore.dev>
In-Reply-To: <82509@nixpkgs.nixlore.dev>
References: <82509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82509#issuecomment-605464531
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for squashing. When there are non-trivial changes, it is nice to have them split into multiple commits. Not only is that easier to review but also, it will be easier to figure out why each line was introduced in future debugging. More descriptive commit messages would be nice, thought (`git rebase --interactive` and change `pick` to `reword`).
