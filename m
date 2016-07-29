From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Fri, 29 Jul 2016 18:28:28 +0000
Message-ID: <13566.c236257734@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566#issuecomment-236257734
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks, I'll use this then, I'll update the PR this week-end.

Other than modifying Gogs source code, last time I checked, I could think of any other way than linking templates in `GOGS_WORK_DIR` and also running the program from `GOGS_WORK_DIR`.

Because Gogs expects to be run from its Go repository, they import / read some paths relative to CWD, and some others from `GOGS_WORK_DIR`.
