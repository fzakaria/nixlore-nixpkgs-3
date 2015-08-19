From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: improvement.
Date: Wed, 19 Aug 2015 13:27:49 +0000
Message-ID: <9269.c132596546@nixpkgs.nixlore.dev>
In-Reply-To: <9269@nixpkgs.nixlore.dev>
References: <9269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9269#issuecomment-132596546
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig : It seemed fine under xfce. Maybe the icon was merely stretched however, can't tell. I know
however by reading the freedesktop doc that for icons to by retrieved properly you have to
refer it by name so that the proper size / type could be retrieved in the appropriate theme which
will not be the case with previous version. The main issue I had was:
-  drag and drop the icon on my desktop or panel
-  upgrade chrome
-  run gc
-  now my desktop/panel icon could definitely not be retrieved.

Most likely themes were broken as well.
