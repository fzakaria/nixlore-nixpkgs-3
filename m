From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Fri, 21 Jun 2013 21:04:09 +0000
Message-ID: <649.c19840640@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19840640
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do a better derivation for mesa_full (with mesa_original_full, etc and lowPrio), then
the is no point in trying to move some less usefull library in another location.

If all your installed software require mesa, you will have mesa, it at least one software require mesa_full you will have mesa_full. I will try to do that on this pull request branch.
