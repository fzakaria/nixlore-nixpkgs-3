From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Thu, 31 Dec 2020 00:11:07 +0000
Message-ID: <80068.c752797350@nixpkgs.nixlore.dev>
In-Reply-To: <80068@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#issuecomment-752797350
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the test expression I provided still failed on master and the patch resolves it. I've updated the test expression hash since alpine's latest image has changed since opening the PR.
