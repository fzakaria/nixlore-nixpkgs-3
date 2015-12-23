From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jenkins enhancement
Date: Wed, 23 Dec 2015 11:58:58 +0000
Message-ID: <11897.c166874251@nixpkgs.nixlore.dev>
In-Reply-To: <11897@nixpkgs.nixlore.dev>
References: <11897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11897#issuecomment-166874251
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I didn't have any problems with a curl to 0.0.0.0
I'm not a network expert but using the broadcast address means it might be sent out to the network. I did some test with wireshark and couldn't detect any outgoing traffic from the vm I was doing the test on so ...
If anyone knows more about this I'm open to suggestions.
