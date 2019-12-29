From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GTX 980 "(EE) No devices detected"
Date: Sun, 29 Dec 2019 12:52:03 +0000
Message-ID: <76569.c569502597@nixpkgs.nixlore.dev>
In-Reply-To: <76569@nixpkgs.nixlore.dev>
References: <76569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76569#issuecomment-569502597
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using only `[ "nvidia" ]`. That's what in the config and the logs above. Any other ideas? (I have also tried running the latest `master` from today but no change.)

I only mentioned having tried `[ "intel" "nvidia" ]` because that was the resolution for many other people who experienced problems with the same Xorg error message.
