From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Go: 1.11.5 -> 1.11.6 and 1.12 -> 1.12.1
Date: Sun, 17 Mar 2019 21:50:42 +0000
Message-ID: <57711.c473718541@nixpkgs.nixlore.dev>
In-Reply-To: <57711@nixpkgs.nixlore.dev>
References: <57711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57711#issuecomment-473718541
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I spoke with @LnL7 with regards to the failing build, and he says that he switched on the sandbox on the Darwin builds and that’s why this PR is failing. I will attempt a fix at a later time.~~ @LnL7 pushed a commit to this PR to fix the check issue on Darwin.

@vcunat please merge this to staging at your earliest convenience.
