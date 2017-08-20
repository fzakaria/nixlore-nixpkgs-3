From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Backport google-chrome and chromium to release-17.03
Date: Sun, 20 Aug 2017 20:17:39 +0000
Message-ID: <28389.c323609207@nixpkgs.nixlore.dev>
In-Reply-To: <28389@nixpkgs.nixlore.dev>
References: <28389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28389#issuecomment-323609207
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport commits should be done with "git cherry-pick -x ...", so we know where they come from and that they don't have to be forward ported to master.
