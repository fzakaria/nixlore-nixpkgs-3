From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 09 Aug 2018 14:25:59 +0000
Message-ID: <40399.c411776446@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-411776446
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @tazjin - thanks for helping. I have made the fixes for logging, merge conflict, and wrapProgram locally, but wasn't able to get to testing it. I can push those tomorrow when I get a little time.

I have given you write access to my nixpkgs fork so that you can push to the branch. However it might be easier if we merge this basic version without all the bells and whistles, then add the fully extensible checks/configuration in a new PR.
