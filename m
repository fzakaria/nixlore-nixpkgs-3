From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Networkmanager: rename service to match upstream
Date: Mon, 18 Mar 2019 22:09:13 +0000
Message-ID: <51382.c474120744@nixpkgs.nixlore.dev>
In-Reply-To: <51382@nixpkgs.nixlore.dev>
References: <51382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51382#issuecomment-474120744
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is one blocker though. When doing the upgrade it did not start NetworkManager again for automatically. Does anybody know why?

I would say this is reasonable price to pay. User can always restart the service manually.
