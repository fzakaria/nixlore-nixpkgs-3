From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fake Xcode derivation
Date: Mon, 25 Jan 2016 13:50:24 +0000
Message-ID: <12604.c174514466@nixpkgs.nixlore.dev>
In-Reply-To: <12604@nixpkgs.nixlore.dev>
References: <12604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12604#issuecomment-174514466
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin nixpkgs is 450MB, let's make sure we don't add sourcecode to it. I'd just create a github repository and use fetchFromGithub to get sources.
