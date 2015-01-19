From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delete obsolete and/or broken GHC versions
Date: Mon, 19 Jan 2015 04:50:25 +0000
Message-ID: <5630.c70446220@nixpkgs.nixlore.dev>
In-Reply-To: <5630@nixpkgs.nixlore.dev>
References: <5630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5630#issuecomment-70446220
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti mind if we revive 7.8.3-binary? @joelteon and I are using it for bootstrapping 7.8.4 in our pure-darwin branch, which we'll soon be starting to merge back to master. 7.8.3-binary is a lot friendlier to us because it supports a clang backend, which happens to be all we can provide. The 7.4-based bootstrap would involve a bunch of shims to pretend clang is gcc again, and that sounds painful. 

We don't necessarily need it in master right now, but we'll likely want to revive it when we merge back from pure-darwin unless you have better suggestions.
