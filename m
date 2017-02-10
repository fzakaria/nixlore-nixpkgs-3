From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: update default cases from KDM/KDE4 to SDDM/KDE5
Date: Fri, 10 Feb 2017 18:51:01 +0000
Message-ID: <22610.c279032008@nixpkgs.nixlore.dev>
In-Reply-To: <22610@nixpkgs.nixlore.dev>
References: <22610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22610#issuecomment-279032008
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, I can happily report that KDE5 now works.

I just had to wait twenty minutes for it to launch, then guess that I needed to disable screen flipping in nvidia-settings. (There's a conflict between screen flipping, g-sync and the OpenGL compositor; if all three are enabled it doesn't work. Oddly enough, disabling flipping does not cause tearing.)
