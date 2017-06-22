From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Thu, 22 Jun 2017 12:45:43 +0000
Message-ID: <26021.c310369343@nixpkgs.nixlore.dev>
In-Reply-To: <26021@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#issuecomment-310369343
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll move it to staging then.  A bunch of stuff broke in the last rebase, so instead of just building `git` and a few other random packages, I'm now trying to build a 'stage 2?' stdenv using `stagesNix` and then I'm going to see if I can build nix itself with that.  That seems a little less arbitrary.
