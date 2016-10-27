From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.10.0 -> 0.12.0
Date: Thu, 27 Oct 2016 18:36:56 +0000
Message-ID: <19903.c256731750@nixpkgs.nixlore.dev>
In-Reply-To: <19903@nixpkgs.nixlore.dev>
References: <19903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19903#issuecomment-256731750
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case anybody ever runs into this:

If you are not using the default kernel, you need to provide it to the module like so

https://github.com/NeQuissimus/DevSetup/blob/1f76d46999658c00f04d5ca198d8eeafd0d16fdb/ux305c.nix#L11
