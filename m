From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpg-error: Enable Aarch32 support for musl
Date: Mon, 26 Nov 2018 19:31:16 +0000
Message-ID: <51013.c441766977@nixpkgs.nixlore.dev>
In-Reply-To: <51013@nixpkgs.nixlore.dev>
References: <51013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51013#issuecomment-441766977
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To change the commit short message you would need to `git commit --amend` (assuming the commit you want to edit is the last one) and force-push to your `travis/libgpg-error-arm` branch after edition.
It will refresh this PR automatically (we'll see only the new rewritten commit)
(double check your `git log` before force pushing though)
