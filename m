From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.enable: udhcpc does only three retries, logic finicky
Date: Mon, 28 May 2018 08:14:55 +0000
Message-ID: <41012.c392454724@nixpkgs.nixlore.dev>
In-Reply-To: <41012@nixpkgs.nixlore.dev>
References: <41012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41012#issuecomment-392454724
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to halt boot until a passphrase was provided over SSH

That’s exactly my use-case as well, and I assume it’s a common one. Setting it to infinite retries by defaul sounds like a good idea then?
