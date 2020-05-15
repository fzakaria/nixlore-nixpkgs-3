From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.3.5 -> 1.4.2
Date: Fri, 15 May 2020 23:16:08 +0000
Message-ID: <87676.r413013049@nixpkgs.nixlore.dev>
In-Reply-To: <87676@nixpkgs.nixlore.dev>
References: <87676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87676#pullrequestreview-413013049
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Have you tried downgrading cmake instead of patching? You could try `cmake_2_8` which already has a top-level attribute. I don't know if it's too old, though.

In any case, I would wait for upstream to comment on the bug before accepting the patch.
