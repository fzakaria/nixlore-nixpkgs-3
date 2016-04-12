From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf now refuses to edit read-only files (was: Citrix Receiver fails to install on 16.03)
Date: Tue, 12 Apr 2016 05:37:08 +0000
Message-ID: <14440.c208716331@nixpkgs.nixlore.dev>
In-Reply-To: <14440@nixpkgs.nixlore.dev>
References: <14440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14440#issuecomment-208716331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's standard to refuse to change read-only files by default, and all known locations where this caused a problem have been fixed.
