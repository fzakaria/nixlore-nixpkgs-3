From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unison: Use HTTPS, not HTTP
Date: Sun, 21 Dec 2014 10:40:33 +0000
Message-ID: <5417.c67766250@nixpkgs.nixlore.dev>
In-Reply-To: <5417@nixpkgs.nixlore.dev>
References: <5417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5417#issuecomment-67766250
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

“insecure” fetching? Do you mean that it’s customary to not use HTTPS,
or something else?

How are the hashes computed? From files that _are_ downloaded via
HTTPS or otherwise verified?

Even with hashes, I still think adding the extra layer of HTTPS would
be good.
