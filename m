From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix the automatic override for networking.nameservers when services.bind is enabled.
Date: Sat, 23 Sep 2017 14:37:25 +0000
Message-ID: <29503.c331639699@nixpkgs.nixlore.dev>
In-Reply-To: <29503@nixpkgs.nixlore.dev>
References: <29503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503#issuecomment-331639699
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Really? Have you tested it? `resolveLocalQueries` defaults to true now so PR shouldn't change the old behavior.
