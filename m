From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a fetchpypi function thats using blake2b for the crypto hash (python)
Date: Sun, 29 Jan 2017 11:10:52 +0000
Message-ID: <21637.c275907239@nixpkgs.nixlore.dev>
In-Reply-To: <21637@nixpkgs.nixlore.dev>
References: <21637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21637#issuecomment-275907239
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `fetchpypi` and `fetchurl` are both fixed output drvs, the implementation should not matter for the output.
