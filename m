From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mediawiki: init service to replace httpd subservice
Date: Wed, 24 Jul 2019 02:09:15 +0000
Message-ID: <62748.c514450330@nixpkgs.nixlore.dev>
In-Reply-To: <62748@nixpkgs.nixlore.dev>
References: <62748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62748#issuecomment-514450330
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test mediawiki

@redvers I have gone back to the way the current `mediawiki` `httpd` subservice handles running commands. Subsequent PRs can add more commands if/when needed. As far as I can tell this PR is now ready for merging.
