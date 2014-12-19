From: "ashalkhakov" <ashalkhakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUstep packages for NixOS
Date: Fri, 19 Dec 2014 10:35:56 +0000
Message-ID: <5197.c67622440@nixpkgs.nixlore.dev>
In-Reply-To: <5197@nixpkgs.nixlore.dev>
References: <5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-67622440
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, time for a heads-up then.

I still have to figure out runtime environment setup (via makeWrapper) for applications. Currently, gdnc/gpbs daemons do not work (and I'm learning systemd), which is why some apps (like GWorkspace) do not work, and other apps (ProjectCenter, Gorm) require such an environment to be setup manually.
