From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Mon, 08 Oct 2018 20:47:50 +0000
Message-ID: <44077.c427973993@nixpkgs.nixlore.dev>
In-Reply-To: <44077@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#issuecomment-427973993
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau I've marked it as broken now. On my system it shows as broken when cross compiling. I have to wait for access to the aarch64 build host before I can work on that issue and would advocate for merging this PR in the meantime, as 1.41.0 is the first version that supports the Prusa MMU 2.0.

For that reason I would also like to backport this to 18.09.
