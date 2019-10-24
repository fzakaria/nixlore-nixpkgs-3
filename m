From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade breaks outbound IPv6 on Linode cloud host
Date: Thu, 24 Oct 2019 02:15:28 +0000
Message-ID: <71273.c545711513@nixpkgs.nixlore.dev>
In-Reply-To: <71273@nixpkgs.nixlore.dev>
References: <71273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71273#issuecomment-545711513
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj you nailed it on the first try!  That fixed it for me.  Linode must be filtering the temporary IPs or something.
