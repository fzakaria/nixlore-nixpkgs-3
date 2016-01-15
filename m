From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-autosync: init at 0.2.3
Date: Fri, 15 Jan 2016 11:04:42 +0000
Message-ID: <12367.c171934320@nixpkgs.nixlore.dev>
In-Reply-To: <12367@nixpkgs.nixlore.dev>
References: <12367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12367#issuecomment-171934320
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo I agree some clarity on the topic in the manual is needed.

By the way, regarding the tests. `hledger` seems to be available, so you could add it as buildInput in order to make the tests run.
