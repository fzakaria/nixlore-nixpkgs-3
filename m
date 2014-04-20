From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] No require file
Date: Sun, 20 Apr 2014 18:54:41 +0000
Message-ID: <2160.c40901961@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160#issuecomment-40901961
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not particularly fond of `requireFile`.  It tends to break builds a lot.

Is there a better way to support the use models of: 
- I bought some software, and I'd like it to run on NixOS?
- I had to agree to a special license for this software, and I'd like it to run on NixOS?
- I'm using nix to stitch together a complex project that has binary blobs?

... and it should be possible to fix `uqm`. Hrm.
