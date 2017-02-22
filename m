From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't adjust laptop screen brightness running Gnome
Date: Wed, 22 Feb 2017 21:42:03 +0000
Message-ID: <23083.c281813442@nixpkgs.nixlore.dev>
In-Reply-To: <23083@nixpkgs.nixlore.dev>
References: <23083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23083#issuecomment-281813442
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't see the way how it's trying to find `pkexec`.  There might be no significant advantage of splitting `.out` and `.bin` of polkit, so if it should cause problems we can't avoid...
