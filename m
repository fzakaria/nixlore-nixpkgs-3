From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of gnome2 package set
Date: Wed, 02 Jan 2019 01:17:25 +0000
Message-ID: <39976.c450770957@nixpkgs.nixlore.dev>
In-Reply-To: <39976@nixpkgs.nixlore.dev>
References: <39976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39976#issuecomment-450770957
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shutter is the last package depending on goocanvas 1.0 (via perl module) but GTK 3 support still has long way to go https://launchpad.net/shutter/+milestone/road-to-gtk3. It is an optional dependency, do we keep it?
