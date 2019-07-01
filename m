From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: 1.5.2 -> 1.7.0
Date: Mon, 01 Jul 2019 02:38:39 +0000
Message-ID: <63972.r256112371@nixpkgs.nixlore.dev>
In-Reply-To: <63972@nixpkgs.nixlore.dev>
References: <63972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63972#pullrequestreview-256112371
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please drop `doCheck = true;` (some reason can't suggest that on GitHub) and use the new `pytest` command in the `checkPhase`?

Other than that LGTM.
