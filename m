From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Wrapper & Chromium have a very limited mime type list
Date: Mon, 19 Mar 2018 20:11:54 +0000
Message-ID: <37366.c374355682@nixpkgs.nixlore.dev>
In-Reply-To: <37366@nixpkgs.nixlore.dev>
References: <37366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37366#issuecomment-374355682
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a DE and so I have never used files associations but it seems pretty straightforward: just add more mime types [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/wrapper.nix#L89) and [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/default.nix#L44)
