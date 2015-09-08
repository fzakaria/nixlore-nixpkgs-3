From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove desktopManagerHandlesLidAndPower
Date: Tue, 08 Sep 2015 15:08:29 +0000
Message-ID: <9642.c138595208@nixpkgs.nixlore.dev>
In-Reply-To: <9642@nixpkgs.nixlore.dev>
References: <9642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9642#issuecomment-138595208
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the ESR post BTW :-) Options are bad m'kay. The only reason this particular option existed was because back then desktop environments didn't know about systemd inhibitors, so we had to set the inhibitor ourselves. And it was only intended as an internal option (i.e. not for end users), but we didn't have a way to mark internal options then.
