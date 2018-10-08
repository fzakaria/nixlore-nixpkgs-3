From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix imperative containers
Date: Mon, 08 Oct 2018 09:01:38 +0000
Message-ID: <47917.c427764436@nixpkgs.nixlore.dev>
In-Reply-To: <47917@nixpkgs.nixlore.dev>
References: <47917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47917#issuecomment-427764436
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay @samueldr I fixed it..  `--amend`'ed the last commit with the fix, so'll you'll have to force-pull.

I ran the regression test in the _vm_ instead of the _container_ inside the _vm_.     The regression test should now properly trigger a failure when you revert `3624bb536244ea99f9f9a6d18ff00bbe4a5204af`
