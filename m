From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stumpwm: update and refactoring
Date: Mon, 13 Oct 2014 11:26:57 +0000
Message-ID: <4387.c58879573@nixpkgs.nixlore.dev>
In-Reply-To: <4387@nixpkgs.nixlore.dev>
References: <4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4387#issuecomment-58879573
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c 
Sorry for the delay. I had a quite busy week. 

Well, as far as I can tell, there are no quicklisp packages needed for this version of stumpwm and its extensions. I looked through the code and found none. When the next release is made, `stumpwm-contrib` is reorganized. I looked through that as well and found only one dependency besides `stumpwm`, `clx-truetype`. However, I do not know when this new release will be made.
