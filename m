From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-mozc not starting (possibly libc-related)
Date: Sun, 03 Dec 2017 14:33:21 +0000
Message-ID: <32273.c348776217@nixpkgs.nixlore.dev>
In-Reply-To: <32273@nixpkgs.nixlore.dev>
References: <32273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32273#issuecomment-348776217
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely mismatching versions of some packages.  Impure plugins like ibus are sensitive to some kind of changes.  I would try force-updating all related packages (and NixOS) to the same channel revision.
