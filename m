From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gold: Doesn't correctly set rpath in certain instances
Date: Tue, 04 Nov 2014 03:17:06 +0000
Message-ID: <1963.c61587928@nixpkgs.nixlore.dev>
In-Reply-To: <1963@nixpkgs.nixlore.dev>
References: <1963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1963#issuecomment-61587928
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've observed this bug while packaging #4822 . You can (hopefully) reproduce this bug by building this package with commented out sed-patch in preBuild. Use "V=y" make flag to get verbose build.
