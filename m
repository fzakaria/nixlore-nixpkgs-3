From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: broken build on master
Date: Wed, 04 Dec 2019 00:21:16 +0000
Message-ID: <74948.c561417729@nixpkgs.nixlore.dev>
In-Reply-To: <74948@nixpkgs.nixlore.dev>
References: <74948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74948#issuecomment-561417729
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possibility to fix this would be to use `poppler_0_61`: #74951 ... haven't finished compiling but seems to work.

Other possibility is to use bundled version of poppler (0.74): #74952 ... haven't tested this at all.

I don't have fast machine to test this quickly, can someone perhaps ask the bot to build these?
