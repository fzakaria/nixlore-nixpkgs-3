From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: fix nix-hacks.patch with the latest version of Bazel
Date: Thu, 13 Jun 2019 03:51:11 +0000
Message-ID: <63052.c501538057@nixpkgs.nixlore.dev>
In-Reply-To: <63052@nixpkgs.nixlore.dev>
References: <63052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63052#issuecomment-501538057
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I'm not too fond of the way I wrote the tests for the version with nix hacks, so please let me know if you have suggestions.

I have an overlay on my system that enables it, so thanks to this failure, I can now track it down and get rid of it. Does anyone know what are these hacks for?
