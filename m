From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: fix executable path in dbus service
Date: Fri, 08 Feb 2019 07:13:06 +0000
Message-ID: <55323.c461712123@nixpkgs.nixlore.dev>
In-Reply-To: <55323@nixpkgs.nixlore.dev>
References: <55323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55323#issuecomment-461712123
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably get rid of most usages of `services.dbus.packages` by just pulling everything from environment.systemPackages instead by default.
