From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: 5.0-r1 -> 5.0-r1 with gtk3 support
Date: Thu, 23 Feb 2017 21:23:15 +0000
Message-ID: <22911.c282125496@nixpkgs.nixlore.dev>
In-Reply-To: <22911@nixpkgs.nixlore.dev>
References: <22911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22911#issuecomment-282125496
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paperdigits right now it's a workaround. I tried the `gtk3` version (it builds fine after replacing a few dependencies) but looks horrible for some reason (missing themes, icons, etc. - I'm not entirely sure what causes this) and I didn't have the time to hunt down these issues.

That said, I'd accept a PR to switch to the `gtk3` version any time.
