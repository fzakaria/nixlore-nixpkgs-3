From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add orc 0.4.17
Date: Sun, 11 Aug 2013 12:01:25 +0000
Message-ID: <818.c22456658@nixpkgs.nixlore.dev>
In-Reply-To: <818@nixpkgs.nixlore.dev>
References: <818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/818#issuecomment-22456658
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat , sorry for unaware your work, I have write trivial exprs to install gstreamer-1.0 locally.
And I noticed that exprs in nixpkgs or your repo both remove the  gtk-doc, 
why not just split to multiple outputs, out(libs, required by other packages at build time), plugins(in lib/gstreamer-1.0), and doc?
