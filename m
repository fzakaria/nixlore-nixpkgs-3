From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Mon, 25 Feb 2019 13:34:53 +0000
Message-ID: <56338.c467012900@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-467012900
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think that it might be easier to only support one backend. I'm i.e. hesitant to merge PRs like #52685 which actually fixes problems, but I'm absolutely unsure about the fallout and possible follow-up issues that are even harder to fix.

I'd propose to gather all issues with vim-packages (such as the `vim-go` issues), fix them and then start a deprecation process for all of the other packages.
