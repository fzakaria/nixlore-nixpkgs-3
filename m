From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups.pl: use atomic write_file
Date: Wed, 23 Sep 2020 07:13:07 +0000
Message-ID: <82755.c697179852@nixpkgs.nixlore.dev>
In-Reply-To: <82755@nixpkgs.nixlore.dev>
References: <82755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82755#issuecomment-697179852
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked using the atomic flag on its own is sufficient: https://github.com/perhunter/slurp/blob/d909fac92e6eb0592362c8337c7abc7f4693ac94/lib/File/Slurp.pm#L284
