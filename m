From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building go 1.8 fails
Date: Thu, 23 Feb 2017 21:04:55 +0000
Message-ID: <20082.c282120700@nixpkgs.nixlore.dev>
In-Reply-To: <20082@nixpkgs.nixlore.dev>
References: <20082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20082#issuecomment-282120700
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I have fixed this without removal of the test phase (specifically, applying a patch to remove the internal pie linking behavior in the test.go).

I will put up a PR soon and link to this ticket.
