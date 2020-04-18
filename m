From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Sat, 18 Apr 2020 16:22:44 +0000
Message-ID: <83474.c615898239@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-615898239
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy yes, I'm all for improving the tests, and see no reason for not backporting this into 20.03.

Can you move all these commits into a separate PR, and rebase this one on top of it?
They're currently a bit interleaved with the acme-dns addition, and having this two separate PRs makes reviewing things a lot easier…
