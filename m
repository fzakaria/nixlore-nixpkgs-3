From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm does not "remember" user session
Date: Tue, 02 Jan 2018 05:54:12 +0000
Message-ID: <10349.c354706741@nixpkgs.nixlore.dev>
In-Reply-To: <10349@nixpkgs.nixlore.dev>
References: <10349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10349#issuecomment-354706741
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is solved for me as well when adding `programs.fish.enable = true;` in addition to setting the shell of the user for exactly the reason @pbogdan explained. Thanks!
(NixOS 17.09)
