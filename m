From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-pin: 0.1.2 -> 0.2.2
Date: Mon, 23 Apr 2018 05:50:07 +0000
Message-ID: <39323.c383461756@nixpkgs.nixlore.dev>
In-Reply-To: <39323@nixpkgs.nixlore.dev>
References: <39323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39323#issuecomment-383461756
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, damn, thanks for reverting. I thought it would be safe, but it looks like you can only use import-from-derivation behind a function (not as a passthru attribute). Fixed version: https://github.com/NixOS/nixpkgs/pull/39355
