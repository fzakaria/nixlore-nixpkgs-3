From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd.service does not shut down cleanly
Date: Wed, 14 Dec 2016 22:17:16 +0000
Message-ID: <21136.c267174477@nixpkgs.nixlore.dev>
In-Reply-To: <21136@nixpkgs.nixlore.dev>
References: <21136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21136#issuecomment-267174477
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 sadly adding those options doesn't seem to have affected it at all - ntpd is still defunct at startup, and the same strace output is produced when trying to stop the service.
