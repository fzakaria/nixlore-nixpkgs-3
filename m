From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switching to 19.09 produces unpredictable interface names
Date: Mon, 14 Oct 2019 20:52:02 +0000
Message-ID: <71082.c541914461@nixpkgs.nixlore.dev>
In-Reply-To: <71082@nixpkgs.nixlore.dev>
References: <71082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71082#issuecomment-541914461
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric while `iwd` itself is quite experimental, they also mention iwd actively started managing network interfaces by themselves (removing and recreating as it pleases), so there's no guarantees these interface names stay stable:

https://iwd.wiki.kernel.org/interface_lifecycle
