From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gym: disable due to missing dependencies
Date: Mon, 16 Dec 2019 21:02:14 +0000
Message-ID: <75749.c566241531@nixpkgs.nixlore.dev>
In-Reply-To: <75749@nixpkgs.nixlore.dev>
References: <75749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75749#issuecomment-566241531
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other option would be to revert this, as it was done blindly during the great python3.8 mass-update
https://github.com/NixOS/nixpkgs/commit/8ee4062480e78f17f47c0e9893c6e16fdff35b73
