From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom (the game) crashes
Date: Mon, 22 Oct 2018 19:19:31 +0000
Message-ID: <42245.c431945769@nixpkgs.nixlore.dev>
In-Reply-To: <42245@nixpkgs.nixlore.dev>
References: <42245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42245#issuecomment-431945769
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it's a complicated issue.
How do other distributions handle this case? Should we wrap the original game in the case the user didn't supply a game file and show the help for example (and exit with code 0)? this would make automatic updating and testing easier.
