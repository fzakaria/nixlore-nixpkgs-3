From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add setup-hook to fix darwin frameworks
Date: Sat, 18 Feb 2017 16:51:47 +0000
Message-ID: <22571.c280857999@nixpkgs.nixlore.dev>
In-Reply-To: <22571@nixpkgs.nixlore.dev>
References: <22571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22571#issuecomment-280857999
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to apply this in the context of pygtk, tryton and xournal, without success. Think that I would have to apply it in the dependencies of them, but then it's kind of the same as making CF impure for everything.

Starting to think that the wrapper approach for applications on a case by case base is probably the best we can do at the moment.
