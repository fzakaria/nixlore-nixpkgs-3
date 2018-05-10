From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On system with nsscache required "cannot find name for user"
Date: Thu, 10 May 2018 00:45:34 +0000
Message-ID: <36297.c387916871@nixpkgs.nixlore.dev>
In-Reply-To: <36297@nixpkgs.nixlore.dev>
References: <36297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36297#issuecomment-387916871
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the same problem, but with `sssd` and `libnss_sss.so`.  Assuming that we don't want to modify the host OS (RHEL 7.4 in my case), is the best way forward to set an overlay that adds `sssd` as a dependency of `glibc`, as berdario suggests?
