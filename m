From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/artwork
Date: Thu, 24 Apr 2014 21:54:17 +0000
Message-ID: <2214.c41337578@nixpkgs.nixlore.dev>
In-Reply-To: <2214@nixpkgs.nixlore.dev>
References: <2214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2214#issuecomment-41337578
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git can handle such files quite well from my experience, see https://github.com/nemequ/vala-girs/tree/master/gir-1.0 . Some gir is 1mb, some are 5-6mb. We aren't talking about anything about 50mb per file. And I don't think we're going to have a lot of files or changes either.
Uploading to tarballs.nixos.org is opaque from a contribution view point in my opinion. Of course not in nixpkgs either. I believe a nixos-artwork repo wouldn't be bad even long term.
Github about large files: https://help.github.com/articles/working-with-large-files
Some examples:
- https://github.com/openSUSE/artwork
- https://github.com/github/media
- https://github.com/sparkfun/3D_Models
- https://github.com/GNOME/gnome-backgrounds
