From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: Patch file to get rid of python error
Date: Thu, 14 Feb 2019 16:32:02 +0000
Message-ID: <55769.c463695142@nixpkgs.nixlore.dev>
In-Reply-To: <55769@nixpkgs.nixlore.dev>
References: <55769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55769#issuecomment-463695142
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's crazy, but when Python reads in the file, it chokes on the comment.
