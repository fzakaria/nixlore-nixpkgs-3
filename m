From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftk: reinit at 3.0.8
Date: Thu, 12 Dec 2019 18:42:02 +0000
Message-ID: <75534.c565132187@nixpkgs.nixlore.dev>
In-Reply-To: <75534@nixpkgs.nixlore.dev>
References: <75534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75534#issuecomment-565132187
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff looks fine. I wonder if it is a good idea to have both for some time (so that there is an easy way to the old one in case something rare is found).
>

I've added a copy as pdftk-legacy, maybe after the next release that can be removed. 

> The succesful build that prints a ton of Java compilation errors looks scary…

It worked because those wrongly encoded chars were only in comments, I've fixed the gradle call so it's not as scary now.
