From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Downgrade glibc in FHS user environment
Date: Sun, 28 May 2017 10:57:42 +0000
Message-ID: <26167.c304506723@nixpkgs.nixlore.dev>
In-Reply-To: <26167@nixpkgs.nixlore.dev>
References: <26167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26167#issuecomment-304506723
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Try adding `lib.hiPrio glibc` -- does that help?
