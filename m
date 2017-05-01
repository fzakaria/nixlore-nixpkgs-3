From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Mon, 01 May 2017 18:58:48 +0000
Message-ID: <22599.c298402853@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-298402853
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use https://github.com/LosFuzzys/MediaWiki-OAuth2-Github but the SQL for creating tables isn't postgres compatible. I tried to hack it to work with postgres, but it then fails with an error: Exception encountered, of type "LogicException" when I don't specify a required_org.
https://github.com/Schine/MW-OAuth2Client requires extra dependencies to be installed with composer, so I didn't investigate it much.
