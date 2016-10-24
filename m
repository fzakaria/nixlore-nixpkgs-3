From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octave: darwin fix
Date: Mon, 24 Oct 2016 21:08:59 +0000
Message-ID: <19816.c255866788@nixpkgs.nixlore.dev>
In-Reply-To: <19816@nixpkgs.nixlore.dev>
References: <19816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19816#issuecomment-255866788
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I was creating this PR I thought that this would be only a temporary solution so that somebody interested in octave on darwin could eventually fix this properly. What you propose does provide a slightly better interface for overrides, but it also sweeps the problem under the rug (top-packages) where it will be less visible. I don't have a specific preference here, so if you are still sure, I can update the PR in a little while.
