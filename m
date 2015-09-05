From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 11:08:36 +0000
Message-ID: <9666.c137943566@nixpkgs.nixlore.dev>
In-Reply-To: <9666@nixpkgs.nixlore.dev>
References: <9666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9666#issuecomment-137943566
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, now that I thought more about it, maybe it's better to make this more focused and only solve the stdenv related problem without messing up any packages, guess adjusting packages is afterwards easy, since they should not cause mass rebuilds.
