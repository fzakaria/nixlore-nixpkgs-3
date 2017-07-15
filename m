From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 15 Jul 2017 05:57:06 +0000
Message-ID: <27319.c315512351@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315512351
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan Thanks =) I agree about the naming of `overridePackage`; I think it's definitely the wrong name. I'm just not sure how to encapsulate the idea that it can both override and extend in one name. I guess the easy answer would be `overrideAndExtend` =P
