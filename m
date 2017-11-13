From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_mptcp: makes linux_mptcp.override works
Date: Mon, 13 Nov 2017 10:27:36 +0000
Message-ID: <31596.r76052595@nixpkgs.nixlore.dev>
In-Reply-To: <31596@nixpkgs.nixlore.dev>
References: <31596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31596#pullrequestreview-76052595
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I think this should be reverted. There is already a way to implement the required task without changing nixpkgs. If we really want this change to be merged, we should apply it to all the kernels in nixpkgs, not only this one.
