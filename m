From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt5: 5.10 -> 5.11
Date: Mon, 11 Jun 2018 19:07:52 +0000
Message-ID: <41095.c396352429@nixpkgs.nixlore.dev>
In-Reply-To: <41095@nixpkgs.nixlore.dev>
References: <41095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41095#issuecomment-396352429
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr Those where broken before so this is good to go for darwin, but looks an evaluation issue was introduced in the mean time.

We can't upgrade the sdk like we normally would because apple still has not opensourced one of the core components for 10.11, so that requires overhauling part of the stdenv an introduces another impurity which we've been trying to avoid until now.
