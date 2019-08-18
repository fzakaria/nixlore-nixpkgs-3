From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sun, 18 Aug 2019 08:03:02 +0000
Message-ID: <66528.c522300576@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-522300576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if the locale archive format has changed in an incompatible way?  If not, I would **not** rename the `LOCALE_ARCHIVE_2_27` env vars.

EDIT: after reading the changelogs, I believe it has not.  _The size of full-locale archive roughly doubled to ~210 MB, allegedly due to some large unicode updates, but that doesn't seem really related._
