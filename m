From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed fonts are not visible to xfontsel
Date: Tue, 03 May 2016 20:53:41 +0000
Message-ID: <15189.c216661279@nixpkgs.nixlore.dev>
In-Reply-To: <15189@nixpkgs.nixlore.dev>
References: <15189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15189#issuecomment-216661279
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanations, this is not a bug then, I'm closing the issue.
However, `clx-truetype` fails to find the fonts, and I cannot add a path to `*font-dirs*`, because of https://github.com/NixOS/nixpkgs/issues/15194.
