From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Sun, 02 Aug 2020 05:51:17 +0000
Message-ID: <68349.c667632065@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-667632065
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it will work with `virtualisation.docker.extraOptions` if I add the "fixed-cidr-v6" field. Haven't tried.
