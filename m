From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall: We are not good ICMP citizens by default
Date: Fri, 12 Feb 2016 09:38:56 +0000
Message-ID: <12927.c183252916@nixpkgs.nixlore.dev>
In-Reply-To: <12927@nixpkgs.nixlore.dev>
References: <12927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12927#issuecomment-183252916
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with current "firewall enabled by default" setting (though I disable it on all "desktop" machines), but I don't like blocking ICMP as a security measure (it's "not nice" and obscurity != security), so I have it enabled everywhere.
