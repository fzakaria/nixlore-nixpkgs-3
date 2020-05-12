From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Tue, 12 May 2020 11:39:28 +0000
Message-ID: <86561.c627290043@nixpkgs.nixlore.dev>
In-Reply-To: <86561@nixpkgs.nixlore.dev>
References: <86561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86561#issuecomment-627290043
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu I've tested it now with this MR, but I'm just getting the old gitlab-runner (12.4.1). Is there any way to specify the latest runner. I've seen the package option but I'm not sure how to bump something there. Should already be at `pkgs.gitlab-runner`

12.4.1 is in 19.09. You can upgrade to 20.03 or unstable for newer version.
