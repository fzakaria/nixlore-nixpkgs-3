From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: support running from systemd --user instance
Date: Thu, 14 Apr 2016 13:42:12 +0000
Message-ID: <14683.c209948101@nixpkgs.nixlore.dev>
In-Reply-To: <14683@nixpkgs.nixlore.dev>
References: <14683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14683#issuecomment-209948101
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg thanks. It's probably due to some flaky logic in the nox tool, afaik it doesn't just checkout master and then merge the PR into it.
