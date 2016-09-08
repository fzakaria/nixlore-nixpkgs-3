From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: Fails to build if port 1234 is in use
Date: Thu, 08 Sep 2016 01:52:02 +0000
Message-ID: <18399.c245471841@nixpkgs.nixlore.dev>
In-Reply-To: <18399@nixpkgs.nixlore.dev>
References: <18399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18399#issuecomment-245471841
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right you are, that's already implemented. Now I feel silly.

Unfortunately, turning it on breaks the kinda-impure builds in a user account, but.. I should be fixing those anyway.
