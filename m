From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 30 Sep 2019 15:57:26 +0000
Message-ID: <68608.c536628901@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-536628901
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any closure reduction in having a special `glib.bin` which isn't `bindir`? Else I'm not sure if it's worth to fight upstream on this? Having a few binaries less in the user path isn't a huge win in my opinion at least.

(an automatic pkgconfig checker would be pretty handy).
