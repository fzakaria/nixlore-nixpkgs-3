From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Mon, 05 Oct 2015 20:56:10 +0000
Message-ID: <8299.c145666023@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-145666023
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can clean this up and test later this week. It would be nice to have @yochai test this with regard for #10093 after I clean things up. I'm replacing `libstdc++` with NixOS one here, but I need to take a look and see if this is still needed (I can test it on DotA 2, but not on Civ5).
