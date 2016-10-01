From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amazon ec2 and ami fixes
Date: Sat, 01 Oct 2016 12:16:43 +0000
Message-ID: <19031.c250909410@nixpkgs.nixlore.dev>
In-Reply-To: <19031@nixpkgs.nixlore.dev>
References: <19031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19031#issuecomment-250909410
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit wary of the static use of `8.8.8.8` and wonder if there is a better solution / something we're missing. I'm hoping @rbvermaa takes a gander at this, he uses these codepaths extensively.

That said, the changes LGTM :)
