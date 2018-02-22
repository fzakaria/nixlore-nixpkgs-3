From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs master breaks nixops
Date: Thu, 22 Feb 2018 23:55:31 +0000
Message-ID: <34253.c367863490@nixpkgs.nixlore.dev>
In-Reply-To: <34253@nixpkgs.nixlore.dev>
References: <34253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34253#issuecomment-367863490
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixops now fails because `system.nixosVersion` was renamed to `system.nixos.version`. Who is currently maintaining nixops?
