From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several go packages fail for lack of perl in path
Date: Thu, 26 Nov 2015 16:27:02 +0000
Message-ID: <11282.c159954230@nixpkgs.nixlore.dev>
In-Reply-To: <11282@nixpkgs.nixlore.dev>
References: <11282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11282#issuecomment-159954230
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub A git bisect identified your commit, ed2b30dc283f2ec326fe80dc5259682d1f0f4fb3 as the commit that broke this.  Your change to get a new version of parallel is fine, but the other changes in the code fail.
