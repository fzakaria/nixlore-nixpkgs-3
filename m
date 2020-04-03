From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 03 Apr 2020 13:44:19 +0000
Message-ID: <83618.c608441484@nixpkgs.nixlore.dev>
In-Reply-To: <83618@nixpkgs.nixlore.dev>
References: <83618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83618#issuecomment-608441484
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to `neon-0.31.0` breaks `gst-plugins-bad`, no patch upstream for the issue as far as I can see. Patching the meson files to accept `0.31.0` seems to work though, neon says the library is backwards compatible from 0.27.x to 0.31.x, so I'm guessing that should work.
