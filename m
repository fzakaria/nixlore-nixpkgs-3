From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen instead of monitor in kde5 kscreen settings window
Date: Tue, 12 Jan 2016 13:36:35 +0000
Message-ID: <12331.c170913470@nixpkgs.nixlore.dev>
In-Reply-To: <12331@nixpkgs.nixlore.dev>
References: <12331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12331#issuecomment-170913470
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you talking about #11244? This is different from that one. In that one I got error that no kscreen backend is available, but there is no such error at this time.

I'm on unstable channel, but I think I experienced this on KDE Frameworks 5.17 too, but my configuration somehow was working and I ignored it. After today's update my configuration broke and I needed to modify kscreen configuration manually (in .local/share/kscreen). So kscreen actually is available and works. It just doesn't show monitors in settings.
