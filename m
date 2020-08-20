From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delete systemConfig kernel parameter?
Date: Thu, 20 Aug 2020 19:12:56 +0000
Message-ID: <60184.c677848597@nixpkgs.nixlore.dev>
In-Reply-To: <60184@nixpkgs.nixlore.dev>
References: <60184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60184#issuecomment-677848597
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, since technically it _is_ a breaking change, it is a good idea to document it even if it is extremely unlikely to be an issue, if only to practice what we preach. Something along the lines of:

> Starting with this release, generations requiring `systemConfig` to boot will not be bootable anymore. Such generations would be from September 2010 and earlier.
