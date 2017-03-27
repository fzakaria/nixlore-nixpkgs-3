From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsMacport: name change and description
Date: Mon, 27 Mar 2017 20:08:22 +0000
Message-ID: <24303.c289570147@nixpkgs.nixlore.dev>
In-Reply-To: <24303@nixpkgs.nixlore.dev>
References: <24303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24303#issuecomment-289570147
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't get binaries, but I've heard that e.g. in Eelco's company they use(d) the stable channel on Darwin nevertheless.  I don't know if there are many people.

Note that the main motivation was for non-Darwin users, as otherwise nix tries to "upgrade" emacs to to this macport version...
