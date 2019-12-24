From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbfs, nixos/keybase, nixos/kbfs: fix KBFS, add enableRedirector option
Date: Tue, 24 Dec 2019 06:56:35 +0000
Message-ID: <75922.c568673829@nixpkgs.nixlore.dev>
In-Reply-To: <75922@nixpkgs.nixlore.dev>
References: <75922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75922#issuecomment-568673829
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed feedback. I was also able to remove the `NotifyAccess` attrs by using `serviceConfig.ExecStart` instead of `script`.
