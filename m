From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: Fix consistency check
Date: Mon, 18 Nov 2019 14:28:17 +0000
Message-ID: <73577.c555038338@nixpkgs.nixlore.dev>
In-Reply-To: <73577@nixpkgs.nixlore.dev>
References: <73577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73577#issuecomment-555038338
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ good stuff, thanks a lot for your contribution! :+1: I never had the time to sit down and fix this annoying consistency issues.

While it's obvious that `plugins/Installation/FormDatabaseSetup.php`'s integrity check fails due to the patch we apply in the package, I am not sure why the other files differ. Did you find out what's happening there during your research? It would be nice to have the reason for the required `filesToFix` as a comment. Apart from that, this is ready to merge. :)
