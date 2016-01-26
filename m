From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uninitialized values $priority & $oldPriority
Date: Tue, 26 Jan 2016 22:59:18 +0000
Message-ID: <12635.c175282352@nixpkgs.nixlore.dev>
In-Reply-To: <12635@nixpkgs.nixlore.dev>
References: <12635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12635#issuecomment-175282352
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen it too today while building `steam` to test something. I haven't attempted to trace source of the problem yet.

(marking this as a bug because even if it's deprecated, it should throw Nix-level exceptions instead or at least not flood the build log)
