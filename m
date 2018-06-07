From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: use curl with blocking resolver
Date: Thu, 07 Jun 2018 23:37:21 +0000
Message-ID: <41619.c395598942@nixpkgs.nixlore.dev>
In-Reply-To: <41619@nixpkgs.nixlore.dev>
References: <41619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41619#issuecomment-395598942
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like threaded was enabled by default ~7.55 bouncing through commit history.

Then https://github.com/curl/curl/issues/2636#issuecomment-394859741 is not sufficient to explain our case, and I am not sure that this is not a curl bug after all.
