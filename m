From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers break if you have password file on a non-root partition
Date: Sat, 15 Nov 2014 20:10:54 +0000
Message-ID: <4990.c63188427@nixpkgs.nixlore.dev>
In-Reply-To: <4990@nixpkgs.nixlore.dev>
References: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-63188427
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose `/home` isn't mounted at the time the activation script tries to read that file?
