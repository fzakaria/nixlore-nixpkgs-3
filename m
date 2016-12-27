From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Darwin gtk2/pygtk quartz backend
Date: Tue, 27 Dec 2016 10:35:05 +0000
Message-ID: <21382.c269308220@nixpkgs.nixlore.dev>
In-Reply-To: <21382@nixpkgs.nixlore.dev>
References: <21382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21382#issuecomment-269308220
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems that all gtk2 based applications will suffer from https://github.com/NixOS/nixpkgs/issues/12346 until we get that sorted. I wonder if it would be better to make this gtk2 change opt-in and build by default for X11 until that's solved.
