From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect on non-NixOS
Date: Thu, 07 Sep 2017 15:06:19 +0000
Message-ID: <29064.c327828469@nixpkgs.nixlore.dev>
In-Reply-To: <29064@nixpkgs.nixlore.dev>
References: <29064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29064#issuecomment-327828469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to avoid this, is to unset LD_LIBRARY in the libredirect code.
So it will be only used by the actual process will pick it up.
