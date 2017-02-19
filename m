From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antfs-cli and openant: init at unstable-2017-02-11
Date: Sun, 19 Feb 2017 01:17:05 +0000
Message-ID: <22713.c280887731@nixpkgs.nixlore.dev>
In-Reply-To: <22713@nixpkgs.nixlore.dev>
References: <22713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22713#issuecomment-280887731
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review!  I'm not so quick myself, so feel free to take your time on the second round.

I've fixed a few things and squashed my fixes.  Changes include:
- Renaming and re-versioning both packages as "-unstable-2017-02-11".
- Add `platforms = platform.linux` to meta attributes.  (I presume this package isn't intended to work elsewhere as it has install scripts that are hard-coded to install udev rules.)  
- Moved antfs-cli to `pkgs/applications/misc`
