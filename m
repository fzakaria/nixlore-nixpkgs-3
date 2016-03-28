From: "bradediger" <bradediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.0.25.127 -> 1.0.26.125
Date: Mon, 28 Mar 2016 16:38:00 +0000
Message-ID: <14273.c202476187@nixpkgs.nixlore.dev>
In-Reply-To: <14273@nixpkgs.nixlore.dev>
References: <14273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14273#issuecomment-202476187
X-GitHub-Login: bradediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm That was my guess as well. Same problems that I'm currently having with `dropbox-cli`, which has the additional wrinkle that it tries (and fails) to auto-upgrade to bleeding edge every time it starts. 

I wish we had a better story for staying up to date in situations like this without having to experience breakage every few weeks, but for now I'll do my part :-)
