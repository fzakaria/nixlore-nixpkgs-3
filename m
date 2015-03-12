From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: 'amazonkaEnv' is broken
Date: Thu, 12 Mar 2015 11:58:20 +0000
Message-ID: <6584.c78466814@nixpkgs.nixlore.dev>
In-Reply-To: <6584@nixpkgs.nixlore.dev>
References: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584#issuecomment-78466814
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, maybe we should remove the `amazonka` overrides from `master`? Publishing that code there comes with an implicit promise that it can be used, and it appears we cannot keep that promise at the moment?
