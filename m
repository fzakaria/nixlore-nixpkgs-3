From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_2, linux_5_3: fixing nondeterminism
Date: Mon, 07 Oct 2019 15:23:31 +0000
Message-ID: <69222.c539066283@nixpkgs.nixlore.dev>
In-Reply-To: <69222@nixpkgs.nixlore.dev>
References: <69222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69222#issuecomment-539066283
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fantastic! Let's go ahead and merge this. I think moving to `master` directly is completely fine; the borg rebuild numbers are doubled for 2x kernel versions, but in general changes like this go to master anyway.
