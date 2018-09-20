From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: support impure dates
Date: Thu, 20 Sep 2018 19:45:21 +0000
Message-ID: <47005.c423309113@nixpkgs.nixlore.dev>
In-Reply-To: <47005@nixpkgs.nixlore.dev>
References: <47005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47005#issuecomment-423309113
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it _does_ provide a better user experience if you're looking at the output of `docker image list`. The lines are ordered by when they're created, and having your newly loaded image appear by the oldest make them hard to find.  I could replace the vague "improved user experience" nudge with "ordered `docker image list` output"
