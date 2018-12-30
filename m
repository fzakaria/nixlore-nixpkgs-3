From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gitlab-runner: Allow reload instead of restart on configuration change
Date: Sun, 30 Dec 2018 01:45:07 +0000
Message-ID: <53048.c450533501@nixpkgs.nixlore.dev>
In-Reply-To: <53048@nixpkgs.nixlore.dev>
References: <53048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53048#issuecomment-450533501
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should complete gitlab-runner.nix w.r.t. plain docker builds and multiple runners, while deciding on how to continue with backwards compatibility.

I wasn't aware of `gitlab-runner.nix`. It does look intriguing. I'll admit, the current `gitlab-runner` module is quite a pain to work with. That being said, AFAICT this PR does nothing to make this situation worse.
