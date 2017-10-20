From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 61.0.3163.100 -> 62.0.3202.62
Date: Fri, 20 Oct 2017 14:45:48 +0000
Message-ID: <30603.c338227651@nixpkgs.nixlore.dev>
In-Reply-To: <30603@nixpkgs.nixlore.dev>
References: <30603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30603#issuecomment-338227651
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar if you have a build failure, I recommend retrying with the updated (`-r3`) version of the gcc5 patch from gentoo: https://gitweb.gentoo.org/repo/gentoo.git/plain/www-client/chromium/

If you could also compare and update the patches for `chromium 63`, that would be extra nice.

I'll try the builds later, when at home.

thanks
