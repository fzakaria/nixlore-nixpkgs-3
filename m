From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: reload on config change
Date: Sun, 22 Dec 2019 11:21:56 +0000
Message-ID: <74379.c568253308@nixpkgs.nixlore.dev>
In-Reply-To: <74379@nixpkgs.nixlore.dev>
References: <74379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74379#issuecomment-568253308
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like upstream decided to remove the lock file again https://gitlab.com/gitlab-org/gitlab-runner/issues/4876#note_257319457

@flokli Do you know what state changes gitlab-runner does? The only one I know of is if you run `gitlab-runner register` which is not usable with the current nixos module.
