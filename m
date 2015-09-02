From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Wed, 02 Sep 2015 12:19:14 +0000
Message-ID: <9504.c137052535@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-137052535
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the presumption is that builds are pure, so repeated builds will produce the same log output, and then there is no reason to store multiple logs.
