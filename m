From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 22:22:26 +0000
Message-ID: <53111.c450761289@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450761289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, then I think it is because `gapplication` is not installed, we had a [similar issue](https://github.com/andyholmes/gnome-shell-extension-gsconnect/issues/202#issuecomment-449877792) with GSConnect. Do they appear when you install `glib.bin` (or maybe it is in `glib.dev` on the old nixpkgs)? We ought to patch the files.
