From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Fri, 27 Sep 2019 05:00:34 +0000
Message-ID: <69576.c535786075@nixpkgs.nixlore.dev>
In-Reply-To: <69576@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#issuecomment-535786075
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I take it back, I'm going to remove `fsctl` and `iokit-open`. Just because ibtool wants it doesn't mean we need to hand it over; the build seems to work perfectly fine without these.
