From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools: split raw and cooked images
Date: Sun, 02 Feb 2020 13:08:29 +0000
Message-ID: <75810.c581133865@nixpkgs.nixlore.dev>
In-Reply-To: <75810@nixpkgs.nixlore.dev>
References: <75810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75810#issuecomment-581133865
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it would be easier to merge if it didn't change the existing functions. Or build a set of tests that show that there are no regressions for the old usage.
