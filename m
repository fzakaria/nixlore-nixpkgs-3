From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: reload on config change
Date: Mon, 02 Dec 2019 16:49:36 +0000
Message-ID: <74379.c560480545@nixpkgs.nixlore.dev>
In-Reply-To: <74379@nixpkgs.nixlore.dev>
References: <74379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74379#issuecomment-560480545
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to specify to the gitlab-runner where to put the lockfile? `/etc` is not really meant to be writable on NixOS.
