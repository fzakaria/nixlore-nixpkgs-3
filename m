From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Fri, 06 Sep 2019 08:25:33 +0000
Message-ID: <68175.c528762698@nixpkgs.nixlore.dev>
In-Reply-To: <68175@nixpkgs.nixlore.dev>
References: <68175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175#issuecomment-528762698
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That JSON URL seems pretty useful to write an update script!

What we do lose by fetching from flathub is the ability for the build to succeed even if flathub doesn't provide those files anymore.
I looked at the terms provided by Mojang and couldn't find something that unambiguously grants us the right to redistribute the icon, _[EDIT: so I wouldn't want to embed it in the repository like @Infinisil suggested,]_ but I'm not really well versed in legal stuff.
