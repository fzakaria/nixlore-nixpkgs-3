From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System switching overwrites user-set autorepeat
Date: Mon, 25 Jan 2016 20:53:06 +0000
Message-ID: <9364.c174659364@nixpkgs.nixlore.dev>
In-Reply-To: <9364@nixpkgs.nixlore.dev>
References: <9364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9364#issuecomment-174659364
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.redhat.com/show_bug.cgi?id=601853#c12 suggests that the X server could be started with e.g. `-ardelay 200 -arinterval 30` parameters. That'd probably be the best since I presume that would affect hotplugged keyboards as well (in case it works and the xorgs guys haven't broken that either; I didn't test).
