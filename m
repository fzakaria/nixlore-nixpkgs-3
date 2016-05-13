From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: add misssing which dependency
Date: Fri, 13 May 2016 12:09:07 +0000
Message-ID: <15432.c219025854@nixpkgs.nixlore.dev>
In-Reply-To: <15432@nixpkgs.nixlore.dev>
References: <15432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15432#issuecomment-219025854
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be propagatedBuildInputs. But how does it act when it cannot find git? Since git is not an input either. Often having a program use which is undesirable, because you do not know which it will find and use. Instead you would want it to use the version of the application you specify. I suggest you wait for comments of the maintainer @spwhitt.
