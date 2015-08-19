From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove PKG_CONFIG_PATH from profileRelativeEnvVars
Date: Wed, 19 Aug 2015 11:34:39 +0000
Message-ID: <9339.c132556046@nixpkgs.nixlore.dev>
In-Reply-To: <9339@nixpkgs.nixlore.dev>
References: <9339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9339#issuecomment-132556046
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also don't set variables like `LIBRARY_PATH` or `C_INCLUDE_PATH`, which would be necessary if you want NixOS to behave like a "normal" distro wrt software development.
