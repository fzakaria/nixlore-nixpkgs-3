From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pdftk on Darwin
Date: Thu, 28 Sep 2017 13:17:07 +0000
Message-ID: <29715.c332833006@nixpkgs.nixlore.dev>
In-Reply-To: <29715@nixpkgs.nixlore.dev>
References: <29715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29715#issuecomment-332833006
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `gcj` is broken on Linux since #29758.  I suppose we'll go for a workaround analogical to 909a46ff7 (on all platforms, to be more consistent).
