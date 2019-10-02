From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: patch-2.7.6: 2 advisories
Date: Wed, 02 Oct 2019 20:03:52 +0000
Message-ID: <70121.c537656826@nixpkgs.nixlore.dev>
In-Reply-To: <70121@nixpkgs.nixlore.dev>
References: <70121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70121#issuecomment-537656826
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out these are already patched in 19.09 and master, just badly tagged (doesn't help that the same vuln has two CVEs...). I *think* 19.03 might also need the same fix, but I'm not sure why vulnix isn't complaining about it.
