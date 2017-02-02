From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create fetchpypi function that generates name based urls for the prefetch sheme
Date: Thu, 02 Feb 2017 10:07:11 +0000
Message-ID: <22256.c276916385@nixpkgs.nixlore.dev>
In-Reply-To: <22256@nixpkgs.nixlore.dev>
References: <22256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22256#issuecomment-276916385
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your examples. I don't think we should have that many different fetchers. I've merged 695ff0dc09b304f2e0575081c52189893c2f38bc. While `fetchtarball` and `fetchwheel` are public now we might want to change that.
