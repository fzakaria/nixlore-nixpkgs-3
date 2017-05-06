From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: python: pandas 0.19.2 failing tests
Date: Sat, 06 May 2017 08:39:33 +0000
Message-ID: <25417.c299625116@nixpkgs.nixlore.dev>
In-Reply-To: <25417@nixpkgs.nixlore.dev>
References: <25417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25417#issuecomment-299625116
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to fix pytables first to get to the error you are describing: https://github.com/NixOS/nixpkgs/pull/25551
