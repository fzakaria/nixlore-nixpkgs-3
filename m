From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Tue, 19 Feb 2019 17:40:45 +0000
Message-ID: <45670.c465234941@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-465234941
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@calbrecht Thank you for your additions and improvements. I haven't tested your branch yet, but I'd had a brief overlook of the changes. In general, I feel that in order to not overburden the reviewers, we might need to split the changes over multiple PRs. Besides the metrics-server and the multirootca, I see that your PR includes a move from nix expr to json-files for addons, along with the addition the `proxy-client` flags, and general rbac changes. I think that both of our PRs are heavily overloaded and that makes them very difficult to review.

Would it be possible to add the metrics server in a separate PR instead of rebasing and refacoring this one?
