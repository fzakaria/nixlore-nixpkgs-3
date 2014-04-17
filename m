From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify kernel build
Date: Thu, 17 Apr 2014 13:45:15 +0000
Message-ID: <2296.c40715194@nixpkgs.nixlore.dev>
In-Reply-To: <2296@nixpkgs.nixlore.dev>
References: <2296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2296#issuecomment-40715194
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For that to work, you would have to do a separate build for every NixOS module, with all other modules disabled. That's prohibitively expensive.
