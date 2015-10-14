From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start display-manager.service on LiveCD
Date: Wed, 14 Oct 2015 02:30:10 +0000
Message-ID: <10381.c147906208@nixpkgs.nixlore.dev>
In-Reply-To: <10381@nixpkgs.nixlore.dev>
References: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381#issuecomment-147906208
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The live ISOs pass `nomodeset` to kernel now, IIRC. Perhaps that wasn't a good idea and only nouveau should be blacklisted?

I'm not familiar enough with this territory, so I'll leave that up to someone else more experienced. I imagine we want to make the default be whatever works on most current machines, but I wouldn't know whether having keeping or removing `nomodeset` achieves that.
