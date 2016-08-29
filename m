From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Division of packages outputs
Date: Mon, 29 Aug 2016 13:10:53 +0000
Message-ID: <17593.c243119376@nixpkgs.nixlore.dev>
In-Reply-To: <17593@nixpkgs.nixlore.dev>
References: <17593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17593#issuecomment-243119376
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Yes, that's indeed what I wanted, thanks!
So `lib.getOuput "dev"` is the same than `lib.getDev`, right?
EDIT: Checked the code, yes it is
