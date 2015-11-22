From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GhostScript broken on Darwin
Date: Sun, 22 Nov 2015 13:57:27 +0000
Message-ID: <11165.c158761676@nixpkgs.nixlore.dev>
In-Reply-To: <11165@nixpkgs.nixlore.dev>
References: <11165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11165#issuecomment-158761676
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a Mac to test/fix this, but it looks like `install_name_tool` can help you. Just grep for it in nixpkgs and look into http://stackoverflow.com/questions/17703510/dyld-library-not-loaded-reason-image-not-loaded. I hope this helps.
