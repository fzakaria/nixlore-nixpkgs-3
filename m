From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sun, 14 Feb 2021 20:23:36 +0000
Message-ID: <69414.c778836396@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-778836396
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this has stalled from time to time I decided to give a few status updates more or less regularly, also to keep myself motivated :) 

As you can see in https://github.com/Ma27/nixpkgs/tree/networkd-containers I have a basic POC for containers using networkd now where static and dynamic configuration is supported and - in contrast to the upstream units - IPv6 support exists.

As suggested by Arian earlier, it really makes sense to write an RFC here, though this will happen after March since I'll be busy then. Before I'll take care of this, I think it's a good idea to think about how to activate configurations inside containers (see also #84608).

Even though this is in a fairly early stage, I'm happy about feedback btw :)
