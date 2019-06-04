From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: allow setting custom local and host address
Date: Tue, 04 Jun 2019 20:16:19 +0000
Message-ID: <60029.c498826279@nixpkgs.nixlore.dev>
In-Reply-To: <60029@nixpkgs.nixlore.dev>
References: <60029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60029#issuecomment-498826279
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally all NixOS container options should be allowed to specify on command line. This is small step towards that, hence :+1:

Full ack, in fact I'm planning to do this in the long term (and fix the container backend of nixops accordingly).

I'm not sure how far I'll go then, but this was (at least for me) the biggest issue I had and I was motivated to fix it to get a bit more familiar the the code :)
