From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Thu, 27 Oct 2016 05:53:29 +0000
Message-ID: <18386.c256552997@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-256552997
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not much.  But I started building a [drvdiff utility](https://github.com/DavidEGrayson/drvdiff) to help me figure out why my Raspberry Pi cross-compiler would behave so differently than the upstream nixpkgs one (producing output for the wrong ARM architecture).
