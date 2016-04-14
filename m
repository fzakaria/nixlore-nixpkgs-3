From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5's new build hook breaks popular qmake pattern
Date: Thu, 14 Apr 2016 12:01:51 +0000
Message-ID: <14670.c209904538@nixpkgs.nixlore.dev>
In-Reply-To: <14670@nixpkgs.nixlore.dev>
References: <14670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14670#issuecomment-209904538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main advantage I see is that build-input hooks are very flexible &ndash; if there is a need, they can change any phase, any variables, etc... and you don't need to touch any of the "call sites" to add such behavior.
