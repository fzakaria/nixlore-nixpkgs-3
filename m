From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt4.8: darwin compatibility
Date: Tue, 19 Apr 2016 21:12:08 +0000
Message-ID: <14705.c212131999@nixpkgs.nixlore.dev>
In-Reply-To: <14705@nixpkgs.nixlore.dev>
References: <14705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14705#issuecomment-212131999
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing that out, @vbgl. I was following the existing code too blindly. It is fixed now, so non-darwin platforms should be unaffected.
