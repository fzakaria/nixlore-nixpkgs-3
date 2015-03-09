From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup fhs-chrootenv's environment and workaround Steam's sound issues
Date: Mon, 09 Mar 2015 19:00:23 +0000
Message-ID: <6730.c77919495@nixpkgs.nixlore.dev>
In-Reply-To: <6730@nixpkgs.nixlore.dev>
References: <6730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6730#issuecomment-77919495
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it fixed my sound issues at least at expense of ld.so errors spam (it's a shame we don't have LD_PRELOAD_32/LD_PRELOAD_64).
