From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.nautilus does not recognize image mimetypes
Date: Sun, 10 Jan 2016 02:59:30 +0000
Message-ID: <12280.c170304273@nixpkgs.nixlore.dev>
In-Reply-To: <12280@nixpkgs.nixlore.dev>
References: <12280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12280#issuecomment-170304273
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: This issues gets resolved once i manually install "shared_mime_info" as a systemPackage.

I think nautilus should maybe enforce this installation by default?
