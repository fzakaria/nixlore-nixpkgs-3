From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK2 / XFCE 4.14 Adwaita and Adwaita-dark theme has colors mixed up
Date: Thu, 10 Oct 2019 18:43:09 +0000
Message-ID: <70922.c540719728@nixpkgs.nixlore.dev>
In-Reply-To: <70922@nixpkgs.nixlore.dev>
References: <70922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70922#issuecomment-540719728
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If 19.09beta644.4382a143214 is after 19.09pre192418.e19054ab3cd, then I think it regressed between the version you are on and 20.03pre196201.07d4df59626. Something changed recently which broke this; I did not make any changes to my configuration besides upgrading.

I also note that the Adwaita (light) theme has the same problem.
