From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remmina not usable as NX client
Date: Mon, 12 Oct 2015 15:31:59 +0000
Message-ID: <9303.c147439496@nixpkgs.nixlore.dev>
In-Reply-To: <9303@nixpkgs.nixlore.dev>
References: <9303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9303#issuecomment-147439496
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should install `nxproxy` in your environment -- I think maintainers avoided adding it as a dependency on purpose, to make package closure smaller.
