From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: build of trivial packageset fails
Date: Tue, 08 Mar 2016 16:52:16 +0000
Message-ID: <13764.c193862542@nixpkgs.nixlore.dev>
In-Reply-To: <13764@nixpkgs.nixlore.dev>
References: <13764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13764#issuecomment-193862542
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe some things were changed, but the TeX stuff is probably useless if you don't plug any packages at all into it. It seems better to fail early. (EDITED to have cleaner wording.)
