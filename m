From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [19.03] php: 7.1.27 -> 7.1.29, 7.2.16 -> 7.2.18, 7.3.3 -> 7.3.5
Date: Sat, 04 May 2019 15:02:21 +0000
Message-ID: <60881.c489334636@nixpkgs.nixlore.dev>
In-Reply-To: <60881@nixpkgs.nixlore.dev>
References: <60881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60881#issuecomment-489334636
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think up to 500 is in general ok, but I'm not sure there's written guidelines more than "huge rebuilds".

But if we consider the nature of the rebuilds that PHP upgrades cause it should in general not be that large because of the nature of the language. Many rebuilds will be "3 builds of compser, 3 builds of phpcbf, 3 builds of phpcs, etc". Which are really small.
