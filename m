From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.kolourpaint: init
Date: Sat, 18 Mar 2017 14:03:49 +0000
Message-ID: <24007.c287548341@nixpkgs.nixlore.dev>
In-Reply-To: <24007@nixpkgs.nixlore.dev>
References: <24007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24007#issuecomment-287548341
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had that same `xcb` error in my testing of `krfb` (#23755).  However, it only happened when running `./result/bin/krfb` -- once I rebooted into a complete system containing the surrounding new KDE stuff, it worked.  I don't have an explanation for why that fixed it, but @FRidh, can you say which way you were testing?
