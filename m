From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix 2.8.x is out of support since Feb/2015
Date: Mon, 06 Apr 2015 15:06:58 +0000
Message-ID: <7205.c90094652@nixpkgs.nixlore.dev>
In-Reply-To: <7205@nixpkgs.nixlore.dev>
References: <7205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7205#issuecomment-90094652
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I see no  reason to bump postfix in the existing stable branch. Everybody who wants the newer version can easily have it simply by configuring a package override. IMHO, it's fine to ship 2.11 as default in the next release, which is due in May.
