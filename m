From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.samba.syncPasswordsByPam broken because pam_smbpass.so doesn't exist
Date: Sun, 30 Aug 2020 11:30:34 +0000
Message-ID: <54492.c683409262@nixpkgs.nixlore.dev>
In-Reply-To: <54492@nixpkgs.nixlore.dev>
References: <54492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54492#issuecomment-683409262
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still relevant now. I noticed this issue in my system logs as well. Samba is not broken, they've just deprecated this feature. See https://superuser.com/a/478527/430539 and https://bugzilla.samba.org/show_bug.cgi?id=10669#c10 . Here's a PR for us: https://github.com/NixOS/nixpkgs/pull/96672
