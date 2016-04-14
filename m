From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5's new build hook breaks popular qmake pattern
Date: Thu, 14 Apr 2016 11:33:34 +0000
Message-ID: <14670.c209890042@nixpkgs.nixlore.dev>
In-Reply-To: <14670@nixpkgs.nixlore.dev>
References: <14670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14670#issuecomment-209890042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a question whether most Qt users also use `qmake`... but we might add `qt.qmake` attribute for that purpose (including mainly a hook to override `configurePhase`).
