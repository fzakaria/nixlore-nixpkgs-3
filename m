From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `zoom-us` fixes
Date: Tue, 27 Jun 2017 22:28:47 +0000
Message-ID: <26596.c311504294@nixpkgs.nixlore.dev>
In-Reply-To: <26596@nixpkgs.nixlore.dev>
References: <26596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26596#issuecomment-311504294
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst @k0001 @shlevy @kamilchm Would one of you (anyone using something other than the proprietary nvidia driver) mind testing #26916, please? Removing `mesa` from the `LD_LIBRARY_PATH` fixes my problems, but I want to make sure that doesn't introduce problems for everyone else.
