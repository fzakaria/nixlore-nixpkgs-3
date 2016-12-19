From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq package questions
Date: Mon, 19 Dec 2016 11:29:42 +0000
Message-ID: <14829.c267942819@nixpkgs.nixlore.dev>
In-Reply-To: <14829@nixpkgs.nixlore.dev>
References: <14829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14829#issuecomment-267942819
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley @roconnor @thoughtpolice Now that Coq version 8.6 has been released and included in nixpkgs (commit 838a3b4), I'm asking these questions again:
- Isn't it time to switch to a more recent stable version as the default? I would now be in favor of switching directly to Coq 8.6.
- Isn't it time to remove the more than out-of-date coq_HEAD? It made sense at the time to have it but since then, Coq has switched to a faster release cycle so it doesn't make sense to keep it now.
