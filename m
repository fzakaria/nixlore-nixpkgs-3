From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk: 12.0.2 -> 13.0.2
Date: Fri, 11 Oct 2019 21:06:23 +0000
Message-ID: <70983.c541224117@nixpkgs.nixlore.dev>
In-Reply-To: <70983@nixpkgs.nixlore.dev>
References: <70983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70983#issuecomment-541224117
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big GTK thing landing I was thinking of was actually Gnome 3.34 (#68608), but still may be related.  That was between the earlier version of this PR that did build and this one.  The old version was based on d484f2b7fc0834a068e8ace851faa449a03963f5 so the cause of this breakage must be between there and b943338ea582aeb9b0a406d7fb75f3f62bc16a9d.
