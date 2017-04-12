From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] diamond: init at 0.8.36
Date: Wed, 12 Apr 2017 07:16:54 +0000
Message-ID: <23111.c293494541@nixpkgs.nixlore.dev>
In-Reply-To: <23111@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111#issuecomment-293494541
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems that your branch is based on 9ae8ce813e7ed78c138e432c2f04995d5f56dd62. I guess you can `git rebase -i 9ae8ce813e7ed78c138e432c2f04995d5f56dd62` your branch, then remove all the merge commits and other stuff and only leave commits where you added or removed content. From what I can see, this should be only 20fd13d86c.

Then, you can push this branch again...
