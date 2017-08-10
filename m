From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Thu, 10 Aug 2017 20:14:01 +0000
Message-ID: <27972.c321660900@nixpkgs.nixlore.dev>
In-Reply-To: <27972@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#issuecomment-321660900
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With those changes, do you still get the `Gtk-WARNING`? Does the app appear to be themed correctly? If it looks OK, maybe the Gtk warnings could be ignored.
