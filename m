From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem when trying to package nuitka
Date: Fri, 12 Aug 2016 15:13:41 +0000
Message-ID: <17529.c239473724@nixpkgs.nixlore.dev>
In-Reply-To: <17529@nixpkgs.nixlore.dev>
References: <17529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17529#issuecomment-239473724
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed it by not creating any wrapper; we don't need them anyway.

The issue seems solved, and there is a working (though not tested very well) Nuitka in Nixpkgs now.
