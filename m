From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5's new build hook breaks popular qmake pattern
Date: Thu, 14 Apr 2016 11:34:16 +0000
Message-ID: <14670.c209890184@nixpkgs.nixlore.dev>
In-Reply-To: <14670@nixpkgs.nixlore.dev>
References: <14670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14670#issuecomment-209890184
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... so like you just do `buildInputs = [ cmake ];`, you could do the same with `qmake`.
