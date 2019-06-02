From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bepasty: Kind of modernize the module
Date: Sun, 02 Jun 2019 14:06:38 +0000
Message-ID: <61883.c498034409@nixpkgs.nixlore.dev>
In-Reply-To: <61883@nixpkgs.nixlore.dev>
References: <61883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61883#issuecomment-498034409
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume some scripts could be written to take the existing `dataDir` and `workDir` values which aren't null and move the data to the appropriate spot, but I haven't looked into it in depth.
