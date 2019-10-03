From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Thu, 03 Oct 2019 00:32:46 +0000
Message-ID: <70150.c537736559@nixpkgs.nixlore.dev>
In-Reply-To: <70150@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150#issuecomment-537736559
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mujx Thanks for sending this PR.  I've confirmed that this fixes the build on MacOSX.

Could you rebase this PR to get rid of the conflict, possibly on the `haskell-updates` branch?  Once you do that, we can try to get this PR merged in.
