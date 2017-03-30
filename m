From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc6.2 has -Wunused-result by default. Is this really a must?
Date: Thu, 30 Mar 2017 10:00:43 +0000
Message-ID: <24469.c290362621@nixpkgs.nixlore.dev>
In-Reply-To: <24469@nixpkgs.nixlore.dev>
References: <24469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24469#issuecomment-290362621
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a silly warning, as this should be fixed in upstream projects and we normally never change defaults that upstream GCC or other compilers provide.

Warnings should also never be turned off in package builds in nixpkgs except for not making them errors to still allow building projects (`-Wno-error=whatever`)
