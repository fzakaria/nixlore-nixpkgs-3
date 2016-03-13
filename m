From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv preHook: only define $NIX_ENFORCE_PURITY if it hasn't yet been set
Date: Sun, 13 Mar 2016 18:05:15 +0000
Message-ID: <13583.c196013745@nixpkgs.nixlore.dev>
In-Reply-To: <13583@nixpkgs.nixlore.dev>
References: <13583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13583#issuecomment-196013745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, let's use that. I didn't notice that line when checking the reference now. I'll test this now.
