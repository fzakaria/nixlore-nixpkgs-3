From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: fix build
Date: Tue, 13 Mar 2018 10:11:25 +0000
Message-ID: <36822.c372613556@nixpkgs.nixlore.dev>
In-Reply-To: <36822@nixpkgs.nixlore.dev>
References: <36822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36822#issuecomment-372613556
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I misread the Debian bug report. Actually, rush bundles some code from a newer version of gnulib, which caused the build error with gcc7. It does not use our old version of gnulib at all...
