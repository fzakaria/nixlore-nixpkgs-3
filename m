From: "esthermations" <esthermations@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling IBus doesn't put ibus-setup in $PATH
Date: Thu, 12 Oct 2017 10:02:55 +0000
Message-ID: <30265.c336082216@nixpkgs.nixlore.dev>
In-Reply-To: <30265@nixpkgs.nixlore.dev>
References: <30265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30265#issuecomment-336082216
X-GitHub-Login: esthermations
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, IBus is a platform for input methods for non-English languages like Chinese, Japanese, etc. It allows users to type those languages using a standard English keyboard. 

Obviously it can't know which language you will want to use out-of-the-box, so users need to configure it to their liking, and ibus-setup is how you do that. It doesn't have an editable config file, as far as I can tell.

So something will have to be figured out here -- IBus without ibus-setup is essentially useless, even if it does build. Currently, it's a digital paperweight.
