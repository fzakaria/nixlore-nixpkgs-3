From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers: some tests always succeed
Date: Thu, 05 Jan 2017 17:39:38 +0000
Message-ID: <21044.c270706768@nixpkgs.nixlore.dev>
In-Reply-To: <21044@nixpkgs.nixlore.dev>
References: <21044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21044#issuecomment-270706768
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think switching to `systemd-run --wait` is the best option here. Also see https://github.com/systemd/systemd/issues/4215#issuecomment-269059851
