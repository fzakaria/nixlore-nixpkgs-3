From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Thu, 13 Sep 2018 13:58:09 +0000
Message-ID: <46603.c421016930@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-421016930
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we define correctness as "will the program work in more cases", then the existing situation is worse than the new situation w.r.t. correctness. As such, this can be classified as an optimization. 

Performance optimizations (especially if they do not come with data and are breaking correctness) should be options that organizations can adopt on a case by case basis.
