From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Tue, 15 Dec 2026 00:12:14 +0000
Message-ID: <443520.c7718380321@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-7718380321
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this PR seems to be broken on 26.11, see [this issue](https://github.com/NixOS/nixpkgs/issues/575192). A bunch of kernel modules needed rework to use `modules_install` as the installTarget. I'm trying to patch it to get it working but it's a bit harder since this one's installPhase is more custom
