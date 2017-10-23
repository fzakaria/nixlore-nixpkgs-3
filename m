From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk 2.4: fixup build by using older icu again
Date: Mon, 23 Oct 2017 01:38:34 +0000
Message-ID: <30623.c338526408@nixpkgs.nixlore.dev>
In-Reply-To: <30623@nixpkgs.nixlore.dev>
References: <30623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30623#issuecomment-338526408
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've read https://www.eclipse.org/swt/faq.php, but still don't really understand if that's feasible or how eclipse finds and loads the webkitgtk library.  I would say that "remove eclipse dependency on webkitgtk24" should really be opened as a separate issue, though -- while webkitgtk24 remains in nixpkgs, I think it ought to build.  :)
