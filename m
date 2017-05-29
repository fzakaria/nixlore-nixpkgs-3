From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm does not "remember" user session
Date: Mon, 29 May 2017 19:55:44 +0000
Message-ID: <10349.c304722566@nixpkgs.nixlore.dev>
In-Reply-To: <10349@nixpkgs.nixlore.dev>
References: <10349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10349#issuecomment-304722566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are some new problems there due to [removal of patches](https://github.com/NixOS/nixpkgs/pull/24545#issuecomment-290982871).  I'm getting failures to execute `/bin/rm` which might be related to lightdm clearing the state data.
