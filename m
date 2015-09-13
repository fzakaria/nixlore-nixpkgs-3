From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substitute / substituteInPlace don't fail on missing files
Date: Sun, 13 Sep 2015 08:06:31 +0000
Message-ID: <9744.c139850038@nixpkgs.nixlore.dev>
In-Reply-To: <9744@nixpkgs.nixlore.dev>
References: <9744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9744#issuecomment-139850038
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about making it fail also if the pattern wasn't matched (and thus nothing was substituted). I think this kind of rot is not uncommon and I haven't seen a use case for not failing in such case (though we could add an option for this if there was one).
