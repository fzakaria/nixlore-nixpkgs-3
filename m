From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ppft: use custom checkPhase
Date: Tue, 05 Mar 2019 20:31:23 +0000
Message-ID: <56910.c469845767@nixpkgs.nixlore.dev>
In-Reply-To: <56910@nixpkgs.nixlore.dev>
References: <56910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56910#issuecomment-469845767
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks for taking a look. You're right. It looks like the project uses `python -m ppft.tests` to run tests. I'll update the pull request with a custom checkPhase.
