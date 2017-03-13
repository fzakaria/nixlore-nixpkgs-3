From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: splitString illogical behaviour
Date: Mon, 13 Mar 2017 17:28:18 +0000
Message-ID: <23681.c286181235@nixpkgs.nixlore.dev>
In-Reply-To: <23681@nixpkgs.nixlore.dev>
References: <23681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23681#issuecomment-286181235
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just pushed https://github.com/NixOS/nixpkgs/pull/23851 which fixes the function implementation, however I haven't checked the callers are safe with the new behavior, as if I understood correctly hydra will tell us where to look for instead of blindly checking everything.
