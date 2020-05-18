From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Mon, 18 May 2020 08:22:26 +0000
Message-ID: <87853.c630025009@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-630025009
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

20 concurrent jobs sounds fine to me. This check is quite fast. I don't think there would be a large backlog. We may have around 500 PRs a week which should be well below the 20 jobs at-the-time limit. This task can be moved over to ofborg or even disabled without if it ever leads to issues.
