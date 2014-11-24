From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting container a second time breaks
Date: Mon, 24 Nov 2014 19:34:54 +0000
Message-ID: <4989.c64250101@nixpkgs.nixlore.dev>
In-Reply-To: <4989@nixpkgs.nixlore.dev>
References: <4989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4989#issuecomment-64250101
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try if changing nspawn.cc to deal with EEXIST helps.
