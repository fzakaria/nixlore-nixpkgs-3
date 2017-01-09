From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boo language fails to build on HEAD
Date: Mon, 09 Jan 2017 05:22:06 +0000
Message-ID: <16528.c271212981@nixpkgs.nixlore.dev>
In-Reply-To: <16528@nixpkgs.nixlore.dev>
References: <16528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16528#issuecomment-271212981
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist  I am unable to verify at the moment which packages broke, but the reason why I left mono40 default in place was that too many things broke if I upgraded. If we can build mono and its dependencies with mono46, I see no reason not to upgrade.
