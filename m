From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mediawiki: init service to replace httpd subservice
Date: Wed, 12 Jun 2019 09:54:07 +0000
Message-ID: <62748.c501203349@nixpkgs.nixlore.dev>
In-Reply-To: <62748@nixpkgs.nixlore.dev>
References: <62748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62748#issuecomment-501203349
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@redvers My plan is to add an entry to the release notes and write a quick migration guide. If I was able to migrate all `httpd` subservices into modules before 19.09 I'd try to remove the `extraSubservices` option but maybe that is being too aggressive so I'll add a deprecation message in 19.09 and entirely remove hopefully for 20.03 - the end result being that either way the user will see a message about it.

Thanks for your offer to write the migration guide! I'll ask again if you are using a `mediawiki` subservice on NixOS because it would be super valuable to have an actual user of the module for testing and feedback.

Thanks!
