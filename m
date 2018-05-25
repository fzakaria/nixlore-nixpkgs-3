From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Fri, 25 May 2018 09:22:56 +0000
Message-ID: <41073.c391995285@nixpkgs.nixlore.dev>
In-Reply-To: <41073@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#issuecomment-391995285
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ @cstrahan @azazel75 @srhb 

I cherry-picked @azazel75 commits for updating dashboard and dns, since they contain the manifest changes. Also, 1.5 gig mem seems to be enough for all tests to run smoothly. 

I left out the etcd bump, since I don't think it belongs in this PR. 

Hope y'all agree.
