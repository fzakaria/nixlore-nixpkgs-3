From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03-beta tag isn't picked up by git describe
Date: Mon, 07 Mar 2016 15:56:56 +0000
Message-ID: <13737.c193313520@nixpkgs.nixlore.dev>
In-Reply-To: <13737@nixpkgs.nixlore.dev>
References: <13737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13737#issuecomment-193313520
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think these tags are used for anything except `git describe`. Still, it would be nice if the tag is accurate, i.e. consistent with the 15.09-beta tag, and personally I'd  be willing to live with the inconvenience of having to run `git fetch --tags --force`.
