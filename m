From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: add withPackages
Date: Wed, 26 Feb 2020 23:20:01 +0000
Message-ID: <81100.c591694759@nixpkgs.nixlore.dev>
In-Reply-To: <81100@nixpkgs.nixlore.dev>
References: <81100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81100#issuecomment-591694759
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you give me an example of doing it that way? Adding it to `propagatedBuildInputs` is how the hg-git extension was implemented before it was removed.
