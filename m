From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutris: init at 0.5.2.1
Date: Sat, 25 May 2019 08:01:37 +0000
Message-ID: <61742.c495881957@nixpkgs.nixlore.dev>
In-Reply-To: <61742@nixpkgs.nixlore.dev>
References: <61742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-495881957
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `glib_networking` (someone mentioned it's needed for GOG) and `nss` for Minecraft. @Infinisil can you test if it works now?

Either way let's merge soon and fix issues with particular games via follow-up PRs. I'll do it in several days unless any objections arise.
