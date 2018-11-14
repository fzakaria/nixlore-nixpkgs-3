From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Image looks different in Chromium/GNOME Image Viewer and Firefox/Gimp
Date: Wed, 14 Nov 2018 05:44:56 +0000
Message-ID: <50297.c438545321@nixpkgs.nixlore.dev>
In-Reply-To: <50297@nixpkgs.nixlore.dev>
References: <50297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50297#issuecomment-438545321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eog depends on lcms2 so it should have some colour management support. Since it renders correctly (same as in Firefox) in eog on Ubuntu, I assume it is a bug.
