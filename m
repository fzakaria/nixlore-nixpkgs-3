From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipython lacks readline & colours support
Date: Sat, 03 Oct 2015 06:35:48 +0000
Message-ID: <10190.c145209978@nixpkgs.nixlore.dev>
In-Reply-To: <10190@nixpkgs.nixlore.dev>
References: <10190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10190#issuecomment-145209978
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your report. readline is indeed missing, causing both tab completion not to work and not showing any colors. I'll add the dependency.
