From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updated smartgithg to version `6.5.7`.
Date: Tue, 28 Apr 2015 10:36:45 +0000
Message-ID: <7595.c97009697@nixpkgs.nixlore.dev>
In-Reply-To: <7595@nixpkgs.nixlore.dev>
References: <7595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7595#issuecomment-97009697
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This url leads to 404: download → downloads.

That's bad, I get the same this morning when using the direct link with
both new and former url.

The original reason for the update was that it was complaining
of different sha. Now I understand what occurred for both
the original package creator and myself: as we've been
passing through the site's http://www.syntevo.com/smartgit/download?file=smartgit/smartgit-generic-6_5_7.tar.gz query link to access the download it
succeed in the delay we tested. Now that the download delay expired,
it doesn't work anymore.

Do anyone know how to proceed for such problem?
