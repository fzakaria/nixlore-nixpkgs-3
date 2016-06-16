From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Untangle linux headers from glibc
Date: Thu, 16 Jun 2016 09:13:22 +0000
Message-ID: <16266.c226431187@nixpkgs.nixlore.dev>
In-Reply-To: <16266@nixpkgs.nixlore.dev>
References: <16266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16266#issuecomment-226431187
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok figured out why it's was done the way it was done. So headers are part of libc from nixos's perspective. That's fair.
http://barryk.org/blog/?viewDetailed=02233
