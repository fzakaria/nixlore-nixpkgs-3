From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix buildbot
Date: Thu, 04 May 2017 09:05:33 +0000
Message-ID: <25460.c299132397@nixpkgs.nixlore.dev>
In-Reply-To: <25460@nixpkgs.nixlore.dev>
References: <25460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25460#issuecomment-299132397
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I am mainly marking the necessary packages as broken (`cliff`, `glanceclient`), but the amount of packages to rebuild remains high. Takes me time to download / rebuild everything to see if something broke.

If anyone has a way to set-up a hydra job to give me the list of newly broken ackages, this would help me.
