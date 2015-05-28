From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waking from suspend did not work
Date: Thu, 28 May 2015 19:04:34 +0000
Message-ID: <7271.c106567684@nixpkgs.nixlore.dev>
In-Reply-To: <7271@nixpkgs.nixlore.dev>
References: <7271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7271#issuecomment-106567684
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, 1/10 might be enough to work from, especially for a racy dead-lock. Maybe somebody on the kernel list can help you solidify a test case. Be sure to follow the reporting guideline here: https://www.kernel.org/pub/linux/docs/lkml/reporting-bugs.html
