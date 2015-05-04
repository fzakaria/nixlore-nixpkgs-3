From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Mon, 04 May 2015 17:26:07 +0000
Message-ID: <7696.c98786103@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-98786103
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am guessing you are using a 'stable' release which still has 340.xx as the default nvidia driver, it doesn't have the newer short/long lived drivers (they need to be back ported).
