From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: use llvm 7.x
Date: Wed, 15 May 2019 04:30:37 +0000
Message-ID: <61474.c492499015@nixpkgs.nixlore.dev>
In-Reply-To: <61474@nixpkgs.nixlore.dev>
References: <61474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61474#issuecomment-492499015
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, you're right. I originally had the problem (and made this change) on 19.03, where the default is still 5, but it should be fine on unstable actually. I'll rebase and retarget to 19.03.
