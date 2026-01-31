From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: mount: No such file or directory
Date: Sat, 31 Jan 2026 12:01:21 +0000
Message-ID: <27574.c3828259901@nixpkgs.nixlore.dev>
In-Reply-To: <27574@nixpkgs.nixlore.dev>
References: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-3828259901
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can work around the issue by running `keyctl link @u @s` using `keyctl` from `keyutils` before `ecryptfs-mount-private`.

Thanks for the tip, I also just now had to use `keyctl link @u @s` to get ecryptfs to work.

I wonder why this issue is unfixed for so long. Do people not use ecryptfs on NixOS? :)
