From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Wed, 28 Aug 2019 14:19:41 +0000
Message-ID: <63103.c525767170@nixpkgs.nixlore.dev>
In-Reply-To: <63103@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#issuecomment-525767170
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sure is but I'm not sure how to split it.
The deprecation warning could be merged by itself but it will cause a thousand of warnings. It will probably force people to rewrite their services creating even more conflicts to fix.
Maybe I could split d386bc3 into environment and users.
