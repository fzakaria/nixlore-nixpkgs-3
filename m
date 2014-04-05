From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builders should use ${stdenv.shell} instead of /bin/sh
Date: Sat, 05 Apr 2014 16:27:01 +0000
Message-ID: <183.c39643080@nixpkgs.nixlore.dev>
In-Reply-To: <183@nixpkgs.nixlore.dev>
References: <183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183#issuecomment-39643080
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Do you still have the `patchShebangs` patch around? Would be good to have.

As for this issue... Should we keep this open or just try to fix this incrementally and document that it's the proper best practice?
