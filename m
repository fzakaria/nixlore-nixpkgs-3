From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: "Sign in with google" causes browser to open, without any link
Date: Thu, 19 Dec 2019 14:11:06 +0000
Message-ID: <75903.c567504816@nixpkgs.nixlore.dev>
In-Reply-To: <75903@nixpkgs.nixlore.dev>
References: <75903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75903#issuecomment-567504816
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, still launches one useless browser window for me (with `xdg-open http://` - not sure why / what for) but eventually uses zopen to open the correct URL. And the "Connecting..." issue from my previous post seems to be due to using zoom from 19.09 - with zoom from unstable and making zopen available I can actually authenticate. Only tested with manual steps so I'm also not sure how to incorporate that into the derivation.
