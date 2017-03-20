From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling texture floats in Mesa
Date: Mon, 20 Mar 2017 20:50:32 +0000
Message-ID: <24116.c287893545@nixpkgs.nixlore.dev>
In-Reply-To: <24116@nixpkgs.nixlore.dev>
References: <24116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24116#issuecomment-287893545
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I haven't realized that.  Well, you can at least set `grsecEnabled` by hand in the override for now.  (There's supposed to be some impact on speed somewhere.)
