From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser on ubuntu core dump
Date: Wed, 18 Dec 2019 12:43:37 +0000
Message-ID: <66755.c567016193@nixpkgs.nixlore.dev>
In-Reply-To: <66755@nixpkgs.nixlore.dev>
References: <66755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66755#issuecomment-567016193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's the issue, OpenGL in nixpkgs on non-NixOS is still troublesome, I suppose.  Years ago I decided not spend my time on that combination, as no easy solution could be found (EDIT: well, that seems an understatement).  There are some discussion threads here &ndash; people were sometimes able to make their use case work.  You might want to try https://github.com/NixOS/nixpkgs/pull/62177 (and/or look at the tickets linked in this PR's description)
