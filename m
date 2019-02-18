From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 18.09.1 -> 18.09.2
Date: Mon, 18 Feb 2019 02:36:40 +0000
Message-ID: <55625.c464559115@nixpkgs.nixlore.dev>
In-Reply-To: <55625@nixpkgs.nixlore.dev>
References: <55625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55625#issuecomment-464559115
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR @srhb. Do you know the impact this CVE has on nix installations of docker? My intuition is that it should be minimal because the nix store is usually mounted as read-only, but I'm not 100% sure.
