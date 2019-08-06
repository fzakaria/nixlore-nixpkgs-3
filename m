From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeModulesClosure referencing nonsensical modules
Date: Tue, 06 Aug 2019 21:15:53 +0000
Message-ID: <57421.c518847049@nixpkgs.nixlore.dev>
In-Reply-To: <57421@nixpkgs.nixlore.dev>
References: <57421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57421#issuecomment-518847049
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh I just did a `blame` dive back to 2008: https://github.com/NixOS/nixpkgs/commit/3ee0b9bb74b0331e0aae0bb452074ef14967393f

It was added prior to that, when NixOS was using subversion, so I'm assuming it's been unchanged since the beginning of time.
