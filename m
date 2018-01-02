From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: Fix geoclue2 for macOS
Date: Tue, 02 Jan 2018 02:15:42 +0000
Message-ID: <33304.c354693989@nixpkgs.nixlore.dev>
In-Reply-To: <33304@nixpkgs.nixlore.dev>
References: <33304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33304#issuecomment-354693989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would not it be better to fix `glib_networking` on darwin? I think HTTPS does not work in webkitgtk without it so it is pretty important.

Edit: There is a [homebrew formula](https://github.com/Homebrew/homebrew-core/blob/2ce68529ca77fe1ddb334865d2bea9de6b103219/Formula/glib-networking.rb) so it should work.
