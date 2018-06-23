From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units associated with packages don't get picked up
Date: Sat, 23 Jun 2018 15:01:17 +0000
Message-ID: <42434.c399684734@nixpkgs.nixlore.dev>
In-Reply-To: <42434@nixpkgs.nixlore.dev>
References: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434#issuecomment-399684734
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `systemd-analyze --user unit-paths` seems to think it should pick it up, but even after a `systemd --user daemon-reload` it does not. Not sure what's going on here.
