From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysaml depends on pythonFull?
Date: Mon, 10 Oct 2016 18:26:46 +0000
Message-ID: <19225.c252701145@nixpkgs.nixlore.dev>
In-Reply-To: <19225@nixpkgs.nixlore.dev>
References: <19225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19225#issuecomment-252701145
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin its about 40 MB difference in the case of Python 2.7, of which 20 MB is `tkinter`. I personally don't care at all about this bit of extra space, but others do, so we need to find some kind of balance. In https://github.com/NixOS/nixpkgs/pull/19309 I modified the expressions to put only `tkinter` in a separate output. I think that's the right balance.
