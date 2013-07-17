From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Comply with the Personal Use and Evaluation License
Date: Wed, 17 Jul 2013 12:22:06 +0000
Message-ID: <675.c21108980@nixpkgs.nixlore.dev>
In-Reply-To: <675@nixpkgs.nixlore.dev>
References: <675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/675#issuecomment-21108980
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I cannot figure out why this error did not occurred when I rebuilt it, I may have been distracted :confused: Thank you for your correction and merge.
About the "older builds" page, this is one logical consequence of relying on a main download page: new versions are released on it before being integrated on distributions. Even stable distros would suffer of it if no new version is released before their integration.

Oracle seems to be focusing on virtualbox now ( http://www.zdnet.com/oracle-to-halt-development-of-sun-virtualization-technologies-7000018028/ ), we can expect some evolution (positive or not) as this painful web browsing step is even required for Windows binaries.
