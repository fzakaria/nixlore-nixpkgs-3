From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `inotifyTools` to `inotify-tools`
Date: Tue, 01 Sep 2015 08:44:07 +0000
Message-ID: <9456.c136637844@nixpkgs.nixlore.dev>
In-Reply-To: <9456@nixpkgs.nixlore.dev>
References: <9456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9456#issuecomment-136637844
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mayeu: if you are using the identifier `cool-old-term` (for example), how did you find out about it in the first place? Surely not by guessing. Most of the deprecated names are just aliases &ndash; if you use the new names, _nothing_ changes except that the warning will disappear.

The message could explain all that, and it could also print the new attribute path, with some refactoring, but there is a more serious problem: ATM it throws this trace for **all** deprecated attributes when doing `nix-env -qa`, see comments on 8e8e23d.
