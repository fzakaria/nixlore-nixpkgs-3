From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome session no longer aware of user and kezboard layout
Date: Thu, 20 Apr 2017 18:43:15 +0000
Message-ID: <25060.c295852607@nixpkgs.nixlore.dev>
In-Reply-To: <25060@nixpkgs.nixlore.dev>
References: <25060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25060#issuecomment-295852607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'v been having the same issue for a few weeks. Had been told it was already reported. I guess I should have verified. So gnome doesnt respect the global layout settings, neither does gdm, but up until this bug we were able to set it manually in the gnome settings. There may be a gsettings override to change the keyboard?
