From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableACME without SSL can result in wrong certificate being served
Date: Mon, 07 Aug 2017 16:41:33 +0000
Message-ID: <23711.c320715757@nixpkgs.nixlore.dev>
In-Reply-To: <23711@nixpkgs.nixlore.dev>
References: <23711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23711#issuecomment-320715757
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome!  Unfortunately, I don't have time at the moment to test it, though it looks pretty straightforward.  I'll go ahead and close this, and I (or someone else) can always reopen it if there are still issues.

I think the one remaining minor bit that would make me completely happy is adding a brief comment in the documentation that enableACME that it only fetches the ceritificates; it doesn't enable SSL serving on its own.
