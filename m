From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib is missing GSettings
Date: Tue, 07 Apr 2020 13:27:19 +0000
Message-ID: <25351.c610386107@nixpkgs.nixlore.dev>
In-Reply-To: <25351@nixpkgs.nixlore.dev>
References: <25351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25351#issuecomment-610386107
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Sadly there is no way, yet. The situation will hopefully change once structured attributes are enabled in nixpkgs and declarative wrappers are implemented. See this issue #72074.

> what exactly would we wrap? #83321 is exactly what we need.

Yes, I tried implementing a temporary solution with #83321 because this will take a while before it's usable. It needs some feedback and a lot of testing but it should be working.
