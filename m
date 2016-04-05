From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv_32bit.gcc is broken, breaking e.g. virtualbox
Date: Tue, 05 Apr 2016 18:41:45 +0000
Message-ID: <14465.c205941841@nixpkgs.nixlore.dev>
In-Reply-To: <14465@nixpkgs.nixlore.dev>
References: <14465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14465#issuecomment-205941841
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it confirms my suspicion &ndash; we pass the wrong loader explicitly.
