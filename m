From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services.gitlab-runner builds fail
Date: Thu, 24 Oct 2019 19:24:11 +0000
Message-ID: <53985.c546065891@nixpkgs.nixlore.dev>
In-Reply-To: <53985@nixpkgs.nixlore.dev>
References: <53985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53985#issuecomment-546065891
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone shows up here and wants an easy solution. I forked @arianvp 's work, so that it would work with the `shell` executor and be more specialized to nix based builds.

https://gitlab.com/Fresheyeball/nixos-gitlab-runner
