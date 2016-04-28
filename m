From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Thu, 28 Apr 2016 17:06:22 +0000
Message-ID: <15046.c215496534@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-215496534
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I wonder why we're having problems with it right now... what changed since few weeks? Glib obviously has always been linked to other programs with pkgconfig.
Perhaps pcre was included during the build processes everytime for some other reason? And now it's no more the case? I'd like to know the commit that changed this.
