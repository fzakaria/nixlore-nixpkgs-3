From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt4: add a toplevel entry for the version skype uses
Date: Tue, 26 Apr 2016 21:16:15 +0000
Message-ID: <14751.c214889247@nixpkgs.nixlore.dev>
In-Reply-To: <14751@nixpkgs.nixlore.dev>
References: <14751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14751#issuecomment-214889247
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried -- the thing is -- Skype _works_ when given debug version of Qt. We may try using release version with debug symbols, but at this point I feel this would be too difficult to debug... Might even indicate a bug in GCC!
