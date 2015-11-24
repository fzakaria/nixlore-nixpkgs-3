From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better dconf support, and removal from packages
Date: Tue, 24 Nov 2015 12:00:51 +0000
Message-ID: <11239.c159247532@nixpkgs.nixlore.dev>
In-Reply-To: <11239@nixpkgs.nixlore.dev>
References: <11239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11239#issuecomment-159247532
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About ABI compatibility there's no harm, it's been stable since 2.30. Yet non-nixos users may have troubles as you say.

For icons we have a default, and people can simply override it globally.
For GIO_MODULE however the story is different. Why only dconf and not also glib-networking hardcoded in programs?

About multiple-output, agreed we can do this.
