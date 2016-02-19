From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwd root - installs password hash into world-readable /etc/passwd
Date: Fri, 19 Feb 2016 12:25:18 +0000
Message-ID: <13079.c186196889@nixpkgs.nixlore.dev>
In-Reply-To: <13079@nixpkgs.nixlore.dev>
References: <13079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13079#issuecomment-186196889
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really, there is no wrong or inconsistent system behaviour here. There is, sorry to be so blatant @tera-torn, user error. The passwd(5) man page clearly describes what will happen, when you edit the password field. @tera-torn, you told your tools to put the password in `/etc/passwd`, you should not complain afterwards. And again, a hash value in `/etc/passwd` is by no means a security nightmare as you want people to believe, using full-caps, italics or strong language won't change that.

There is nothing to be done, here. I'd suggest to close the issue.
