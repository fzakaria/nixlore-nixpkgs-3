From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Sun, 16 Dec 2018 12:50:32 +0000
Message-ID: <51918.c447640879@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#issuecomment-447640879
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What needs to be done to get this merged? If doing this tree-wide is making the decision harder, I can split things up in separate PRs as well. For instance, I can do `/{var/,}run/kubernetes` separate from `/{var/,}run/current-system`
