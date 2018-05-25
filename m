From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-kde-qt: Store downloaded files directly in nix/store
Date: Fri, 25 May 2018 14:20:15 +0000
Message-ID: <40987.c392073112@nixpkgs.nixlore.dev>
In-Reply-To: <40987@nixpkgs.nixlore.dev>
References: <40987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40987#issuecomment-392073112
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I know that it is currently not loaded a second time. That was the "solution", I thought of.
Any idea why an url is generated in the first run, that does not work? Maybe we can fix it that way.
