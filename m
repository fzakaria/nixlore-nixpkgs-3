From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manpages fails to build on master
Date: Wed, 18 Apr 2018 01:49:24 +0000
Message-ID: <39090.c382218716@nixpkgs.nixlore.dev>
In-Reply-To: <39090@nixpkgs.nixlore.dev>
References: <39090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39090#issuecomment-382218716
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem as well.  @matthewbauer your patch fixed it for me, (made it build at least, I haven't looked at the output).  I just had to remove `exclude-result-prefixes="str"` for the patch to apply.
