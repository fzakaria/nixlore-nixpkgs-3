From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Darwin gtk2/pygtk quartz backend
Date: Sun, 25 Dec 2016 17:54:00 +0000
Message-ID: <21382.c269131671@nixpkgs.nixlore.dev>
In-Reply-To: <21382@nixpkgs.nixlore.dev>
References: <21382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21382#issuecomment-269131671
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, `gtksourceview` now builds. But this PR breaks `coqide`, `inkscape`, `zim`: they build but crash on startup.
