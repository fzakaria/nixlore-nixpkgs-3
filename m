From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/80] GNOME 3.14
Date: Thu, 27 Nov 2014 14:59:28 +0000
Message-ID: <5052.c64799827@nixpkgs.nixlore.dev>
In-Reply-To: <5052@nixpkgs.nixlore.dev>
References: <5052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5052#issuecomment-64799827
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok about evolution and epiphany it was libwnck and gtkspell peeking gtk 3.12.
Now testing whether using NM 0.9.8.10 instead of 0.9.10.0 is fine.
Also simplifying the gdm patch so I can push it upstream.

If all goes well I'll push to staging.
