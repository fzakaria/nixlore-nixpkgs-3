From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-boxes: unable to use ISO installation media
Date: Thu, 09 Apr 2020 08:20:00 +0000
Message-ID: <84637.c611398468@nixpkgs.nixlore.dev>
In-Reply-To: <84637@nixpkgs.nixlore.dev>
References: <84637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84637#issuecomment-611398468
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boxes update is now in https://github.com/NixOS/nixpkgs/pull/84694 

The libvirt patch is actually included upstream - https://gitlab.com/libvirt/libvirt/-/commit/3918dbd84e4951b43f93fbf50ef52be00274850c 

From what I see it's part of 6.2.0 release with NixOS / nixpkgs currently shipping 6.1.0. I could test the version bump locally instead of patching 6.1.0 but I'm hestitant to submit an update myself as I know next to nothing about libvirt stuff so would prefer to leave it to someone else.
