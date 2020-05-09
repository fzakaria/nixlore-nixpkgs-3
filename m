From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sat, 09 May 2020 18:50:50 +0000
Message-ID: <75827.c626219931@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-626219931
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last change: in https://github.com/NixOS/nixpkgs/pull/85839 I changed the name of `dnnl` to `oneDNN` to track an upstream rename.  That PR has a back-compat alias as `dnnl`, but it looks like OfBorg builds its eval without aliases (which is probably a good thing in general).

Updated pytorch to reference `dnnl` by the new name, but made no other material change.
