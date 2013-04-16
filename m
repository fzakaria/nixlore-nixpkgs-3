From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Addded support for ./doc, ./lib files, added (pre|post)Install support.
Date: Tue, 16 Apr 2013 07:42:56 +0000
Message-ID: <466.c16430716@nixpkgs.nixlore.dev>
In-Reply-To: <466@nixpkgs.nixlore.dev>
References: <466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466#issuecomment-16430716
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does changing **just the wrapper** really affect so many builds? I thought it should only affect environments.

If it does, maybe it would be sooner in master if we put this into x-updates. The thing is that stdenv-updates still needs a lot of fixing. This change (maybe) has the only problem that it affects a lot of packages. It might even be useful to have a branch for such changes, like master-stable (rare hash changes) and master-unstable (often hash changes); but maybe it would just complicate things...
