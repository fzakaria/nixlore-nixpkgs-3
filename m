From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: 0.9.13 -> 0.9.14
Date: Mon, 15 Apr 2019 06:25:52 +0000
Message-ID: <59347.c483123273@nixpkgs.nixlore.dev>
In-Reply-To: <59347@nixpkgs.nixlore.dev>
References: <59347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59347#issuecomment-483123273
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But as far as I can tell, there aren't any actual unit tests in the upstream source. The program does contain a bunch of doctests, but they don't appear to run by default, and at least one has a comment stating that it requires actual hardware plugged in before it will pass.

Please run these doctests in a `checkPhase`.
