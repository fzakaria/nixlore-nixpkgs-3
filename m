From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf setup hook writes to $out
Date: Tue, 22 Apr 2014 09:58:59 +0000
Message-ID: <2115.c41022461@nixpkgs.nixlore.dev>
In-Reply-To: <2115@nixpkgs.nixlore.dev>
References: <2115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2115#issuecomment-41022461
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy you can't just revert that. I'm going to do some test locally to the user (otherwise system-wide it's gdk-pixbuf -> gtk -> webkit) once I manage to have a working nixos.
