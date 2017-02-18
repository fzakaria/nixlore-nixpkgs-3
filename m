From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] KDE: update frameworks and applications
Date: Sat, 18 Feb 2017 07:28:52 +0000
Message-ID: <22698.c280828502@nixpkgs.nixlore.dev>
In-Reply-To: <22698@nixpkgs.nixlore.dev>
References: <22698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22698#issuecomment-280828502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several new build failures in KDE stuff on staging, most likely due to this merge: http://hydra.nixos.org/eval/1333416?filter=&compare=1333281&full=#tabs-now-fail It often seems like they're due to using a different c++ standard, e.g. those errors about not recognizing `nullptr`.
