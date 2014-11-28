From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cairo 1.14.0 causes Racket builds to fail.
Date: Fri, 28 Nov 2014 19:32:36 +0000
Message-ID: <5165.c64923437@nixpkgs.nixlore.dev>
In-Reply-To: <5165@nixpkgs.nixlore.dev>
References: <5165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5165#issuecomment-64923437
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed patched cairo to staging. Better fix the bug, as it can bite us elsewhere. (This staging iteration should still get into the new release.)
