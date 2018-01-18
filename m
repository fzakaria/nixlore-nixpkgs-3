From: "jammerful" <jammerful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shibboleth-se/opensaml: open security issues
Date: Thu, 18 Jan 2018 04:18:08 +0000
Message-ID: <33875.c358533224@nixpkgs.nixlore.dev>
In-Reply-To: <33875@nixpkgs.nixlore.dev>
References: <33875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33875#issuecomment-358533224
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response. Thanks for bringing this to my attention. I will fix the packages in the next few days.

I actually think the bigger issue is this one, which affects the xml parser: https://shibboleth.net/community/advisories/secadv_20180112.txt

So xml-tooling-c also needs to be fixed, and should be marked broken if not fixed.
