From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renpy and renpyMinimal don't evaluate due to sphinx and python version mismatch
Date: Sat, 26 Dec 2026 10:50:53 +0000
Message-ID: <607240.c8091183656@nixpkgs.nixlore.dev>
In-Reply-To: <607240@nixpkgs.nixlore.dev>
References: <607240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607240#issuecomment-8091183656
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226105053.kwM1KO1BO1EfKNZAWeRie1r5bJbbX7ydMOvQZctctD8@z>

I think we should make sphinx have an alternative src based on Python version. Then all Python 3.12 packages depending on it can be fixed.
