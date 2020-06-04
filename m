From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regressions due to patchelf: 0.9 -> 0.10
Date: Thu, 04 Jun 2020 09:31:18 +0000
Message-ID: <69213.c638735404@nixpkgs.nixlore.dev>
In-Reply-To: <69213@nixpkgs.nixlore.dev>
References: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213#issuecomment-638735404
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an error for almost anything in nixpkgs, and the commit mentioned above fixes it for me.

Still, I was unable to use vscode for testing this, because in the past only i686 version appeared to be broken and that platform isn't supported by current vscode.  (With some more work, I can imagine applying the patchelf update to the old nixpkgs and trying that.)

EDIT: so I skipped that, thinking that we need to check _whole_ nixpkgs anyway.
