From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add haskell-lambdabot
Date: Tue, 17 Jul 2012 10:00:21 +0000
Message-ID: <49.c7031221@nixpkgs.nixlore.dev>
In-Reply-To: <49@nixpkgs.nixlore.dev>
References: <49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49#issuecomment-7031221
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build errors you got indicate that `lambdabot-4.2.3.2` doesn't compile with GHC version 7.4.1. This problem is not related to NixOS, I'm afraid, that's a problem with lambdabot that needs to be fixed upstream.

If you have a version of lambdabot that's been fixed, then you should lobby for that version to be uploaded to Hackage, IMHO, so that everyone can benefit from it.
