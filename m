From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable fortify and stackprotector hardening for spl/zfs.
Date: Mon, 25 Jun 2018 09:19:21 +0000
Message-ID: <42430.c399887259@nixpkgs.nixlore.dev>
In-Reply-To: <42430@nixpkgs.nixlore.dev>
References: <42430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42430#issuecomment-399887259
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While "master" seems not to care, cherry-picking into release-18.03 doesn't give working spl/zfs modules unless I also disable the "fortify" hardening for the spl/zfs compilation branch. 

I updated the PR with that, so we cherry-pick into 18.03
