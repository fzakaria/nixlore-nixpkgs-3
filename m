From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Fri, 24 Apr 2020 08:16:36 +0000
Message-ID: <85553.c618873195@nixpkgs.nixlore.dev>
In-Reply-To: <85553@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#issuecomment-618873195
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thanks for the feedback, all done!
Any idea what causes [patchShebangs to not work](https://github.com/NixOS/nixpkgs/pull/85553/files#diff-69e2bbf5129834a0dbcddd2727296488R57-R59)?
It outputs that it's working, but when I cat the file directly after, it's unchanged.

Then we only need a solution for [the dconf issue](https://github.com/NixOS/nixpkgs/issues/85546) and this pkg is good to go!
