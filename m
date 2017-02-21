From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM runtime dependency library is not found when linking application
Date: Tue, 21 Feb 2017 13:37:39 +0000
Message-ID: <23042.c281346236@nixpkgs.nixlore.dev>
In-Reply-To: <23042@nixpkgs.nixlore.dev>
References: <23042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23042#issuecomment-281346236
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as a simple fix, we can add those to `propagatedBuildInputs` (ncurses and zlib).
