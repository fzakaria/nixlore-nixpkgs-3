From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH substituter with nologin as shell should not result in serialized integer error
Date: Tue, 04 Sep 2018 12:13:07 +0000
Message-ID: <37287.c418344325@nixpkgs.nixlore.dev>
In-Reply-To: <37287@nixpkgs.nixlore.dev>
References: <37287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37287#issuecomment-418344325
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some debug echo messages to my profile scripts and I got this error as well (with a different number). To fix it, I had to remove any output from the profiles ...
