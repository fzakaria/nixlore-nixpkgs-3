From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Fri, 04 Apr 2014 01:43:34 +0000
Message-ID: <1083.c39524500@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-39524500
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just patch `systemd` not to put the `O_NOFOLLOW` there? Or what's the point of it?
