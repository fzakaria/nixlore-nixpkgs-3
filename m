From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baudline: use jack2 instead of jack1
Date: Wed, 26 Jul 2017 09:25:16 +0000
Message-ID: <27655.c317999802@nixpkgs.nixlore.dev>
In-Reply-To: <27655@nixpkgs.nixlore.dev>
References: <27655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27655#issuecomment-317999802
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it really doesn't work? I thought jack1 and jack2 were compatible: https://github.com/jackaudio/jackaudio.github.com/wiki/Q_difference_jack1_jack2

If jack1 can work under _some_ circumstances, I'd prefer to just change "jack = libjack2" in all-packages.nix instead, because that preserves the "API".
