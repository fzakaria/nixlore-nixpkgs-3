From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gitlab-runner: Allow reload instead of restart on configuration change
Date: Wed, 02 Jan 2019 13:58:33 +0000
Message-ID: <53048.c450869678@nixpkgs.nixlore.dev>
In-Reply-To: <53048@nixpkgs.nixlore.dev>
References: <53048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53048#issuecomment-450869678
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp, I manually register with `gitlab-runner register` as an unprivileged user and then copy the resulting runner token into the nix configuration.
