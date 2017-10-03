From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: move libcu[...] to lib output
Date: Tue, 03 Oct 2017 13:48:56 +0000
Message-ID: <29925.c333847594@nixpkgs.nixlore.dev>
In-Reply-To: <29925@nixpkgs.nixlore.dev>
References: <29925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29925#issuecomment-333847594
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TravisWhitaker gave a workaround for the problem which I'll PR soon. However my opinion is still that cudatoolkit is effectively broken in master and I still recommend reverting your patch until a working solution is found.
