From: "demyanrogozhin" <demyanrogozhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 0.16.1 -> 0.16.2
Date: Tue, 28 Aug 2018 21:11:12 +0000
Message-ID: <45718.c416741956@nixpkgs.nixlore.dev>
In-Reply-To: <45718@nixpkgs.nixlore.dev>
References: <45718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45718#issuecomment-416741956
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #45279 I added GUI version `particl-qt` along with version bump.
But darwin build fails and also Linux build hangs. 
I decided to open this PR with upgrade of `particl-core` and fix GUI client build meanwhile.
