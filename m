From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Wed, 30 Dec 2026 16:54:36 +0000
Message-ID: <576743.r6563541948@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#pullrequestreview-6563541948
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230165436.qYx_W2Z0VCN_3Kqpf_jKCHD59FL4ggvVlRqFmAMaFTY@z>

Changes requested.

Ok, ok, ok. The following:
- the helix changes need their own commits. Either all helix changes in one, big commit or each change in it's own commit.
- every package, you add, demand their own commit. In this case:
  - mitos
  - mitos-unwrap

That's mandatory to keep your git history clean. Oh and all commits have to be in correct order, of course.
