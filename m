From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix tunnel forwarding broken in 7.7p1
Date: Mon, 08 Oct 2018 06:42:30 +0000
Message-ID: <48031.c427734300@nixpkgs.nixlore.dev>
In-Reply-To: <48031@nixpkgs.nixlore.dev>
References: <48031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48031#issuecomment-427734300
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa This works. (I cherry-picked two commits from your PR over https://github.com/NixOS/nixpkgs-channels/tree/nixos-18.09, and installed `openssh` from the resulting nixpkgs tree. This produced the version that is able to do tunnel device forwarding.)
