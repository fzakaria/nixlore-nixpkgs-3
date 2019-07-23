From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to iterate on failed Haskell builds
Date: Tue, 23 Jul 2019 09:08:54 +0000
Message-ID: <65210.c514123551@nixpkgs.nixlore.dev>
In-Reply-To: <65210@nixpkgs.nixlore.dev>
References: <65210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65210#issuecomment-514123551
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also have a look at `nixpkgs.makeSetupHook`. It allows to enter the build context when the build is failing.
