From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building apvlv on nixos-unstable fails
Date: Sun, 20 Jan 2019 04:10:27 +0000
Message-ID: <54021.c455836100@nixpkgs.nixlore.dev>
In-Reply-To: <54021@nixpkgs.nixlore.dev>
References: <54021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54021#issuecomment-455836100
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They [commented that line out](https://github.com/naihe2010/apvlv/blob/1b5b01ae731a6bc9de3bb8c9a219ca8524cec2bb/src/ApvlvPdf.cc#L32).

So I would suggest, instead of leaving it broken, that we write a little patch that does that and see if we're good.

And also open another issue bringing attention to this, and see if they can make a point release possibly.
