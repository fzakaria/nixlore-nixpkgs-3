From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: add mpris support on linux
Date: Thu, 07 Mar 2019 21:29:41 +0000
Message-ID: <57004.c470702154@nixpkgs.nixlore.dev>
In-Reply-To: <57004@nixpkgs.nixlore.dev>
References: <57004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57004#issuecomment-470702154
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point.

My understanding of MPRIS was also that the communication happened over dbus, but again it looks like you can (and cmus does) use libsystemd: https://github.com/cmus/cmus/blob/483d1862ed023c3e00f2c8c4e71da40022af2f78/configure#L584

I've made the dependency optional via mprisSupport and cleaned up a bit. How does this look to you?
