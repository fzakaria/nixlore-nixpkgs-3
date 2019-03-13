From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt512: patch qtwebengine against CVE-2019-5786
Date: Wed, 13 Mar 2019 12:40:18 +0000
Message-ID: <57526.c472405357@nixpkgs.nixlore.dev>
In-Reply-To: <57526@nixpkgs.nixlore.dev>
References: <57526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57526#issuecomment-472405357
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xantoz thank you for the PR.

It looks like a good thing to fix. Do you have any idea about older versions of QT? I could imagine most of them (that are based of the same engine) have this issue.

We currently have 5.12, 5.11, 5.9, 5.6, 4.8 (and also qt3) in nixpkgs. Checking if the same patch applies to older versions would be good.
