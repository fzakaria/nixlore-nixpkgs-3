From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Provide unpacked source tree derivation for use in tools
Date: Sat, 01 Jul 2017 23:24:12 +0000
Message-ID: <27026.c312460900@nixpkgs.nixlore.dev>
In-Reply-To: <27026@nixpkgs.nixlore.dev>
References: <27026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27026#issuecomment-312460900
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really happy with the unpacking derivation.  It seems like something that would have existed elsewhere by now, but I couldn't find anything to share it with.

Edit: What I mean is, should there be a helper to unpack src to $out?
