From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlist interface scan sometimes reports print allocation error
Date: Tue, 03 Nov 2015 10:20:32 +0000
Message-ID: <10803.c153307555@nixpkgs.nixlore.dev>
In-Reply-To: <10803@nixpkgs.nixlore.dev>
References: <10803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10803#issuecomment-153307555
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've heard that `wireless-tools` is a deprecated interface (`iwconfig`, `iwlist`, ...) and `iw` is the future way of doing these things. Saying that, `iwlist <interface> scan` works for me and `iw <interface> scan` doesn't, but I'm always using `wpa_cli` anyway :-)
