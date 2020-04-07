From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change of acme certificate from simp_le to lego breaks workflow
Date: Tue, 07 Apr 2020 12:23:19 +0000
Message-ID: <84409.c610355123@nixpkgs.nixlore.dev>
In-Reply-To: <84409@nixpkgs.nixlore.dev>
References: <84409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84409#issuecomment-610355123
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The script is taking care to copy them to the appropriate locations, with the right permissions. 

I must have misunderstood the issue, then. So certificates are still under `/var/lib/acme/${name}` where name is the attribute name of the configuration but having multiple certificates with the same CN results in one overwriting another?
