From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: Fix sha256 hash for openapi spec
Date: Mon, 04 May 2020 20:15:46 +0000
Message-ID: <86823.c623682110@nixpkgs.nixlore.dev>
In-Reply-To: <86823@nixpkgs.nixlore.dev>
References: <86823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86823#issuecomment-623682110
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @srhb ,

That makes a lot of sense. I changed the file to fetch from the current release (4.63.1) of the openapi spec from github, and tested the install and basic functionality.
