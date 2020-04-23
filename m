From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 6.1.4 -> 6.1.6
Date: Thu, 23 Apr 2020 20:23:59 +0000
Message-ID: <85556.c618646729@nixpkgs.nixlore.dev>
In-Reply-To: <85556@nixpkgs.nixlore.dev>
References: <85556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85556#issuecomment-618646729
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to debug the tests, findings so far:
`/tmp/.vbox-*-ipc/` does not exist due to `/tmp` does not have sticky bit set
