From: "GauthierPLM" <GauthierPLM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea.* should use bundled JRE and not system JRE
Date: Wed, 05 Apr 2017 10:35:01 +0000
Message-ID: <23115.c291821747@nixpkgs.nixlore.dev>
In-Reply-To: <23115@nixpkgs.nixlore.dev>
References: <23115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23115#issuecomment-291821747
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin I made a PR (#23297) which is supposed to remove old versions of JetBrains products, but we didn't decided yet if it should be merged or not.

I agree with @edwtjo who posted there that we should simply remove old versions and people needing old versions should use an older revision of nixpkgs. It would allow us to simply add `intellij-jdk` as dependency instead of `jdk`.
