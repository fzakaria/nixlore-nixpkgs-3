From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: np2kai
Date: Sat, 19 Dec 2026 23:09:45 +0000
Message-ID: <604772.c7876416737@nixpkgs.nixlore.dev>
In-Reply-To: <604772@nixpkgs.nixlore.dev>
References: <604772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604772#issuecomment-7876416737
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a PR to fix the build on 26.11 instead of backporting the gtk2 removal: https://github.com/NixOS/nixpkgs/pull/604835. So the GTK2 frontend stays as it is there, and hopefully by the next stable the package will be in a better state. 

The wxWidgets frontend seems to have scaling, but AFAIK there's no virtual keyboard. I'd like to give it more testing before enabling it. I will take a look into that audio buffer issue too, thanks for the report.
