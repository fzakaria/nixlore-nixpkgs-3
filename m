From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login with installed kcachegrind makes kde fail on openSUSE.
Date: Sun, 06 Mar 2016 11:31:49 +0000
Message-ID: <13635.c192877700@nixpkgs.nixlore.dev>
In-Reply-To: <13635@nixpkgs.nixlore.dev>
References: <13635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13635#issuecomment-192877700
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's a significant difference of our current KDE5 from KDE4. The apps should be wrapped to use the correct KDE daemons etc. (EDIT: note that this was done by @ttuegel.)
