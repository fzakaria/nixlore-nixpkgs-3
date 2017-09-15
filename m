From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 15 Sep 2017 15:02:23 +0000
Message-ID: <27319.c329808440@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-329808440
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone point out an actual problem with this code? Something that will break, something that will slow down, something that will make future code harder to reason about, anything?

We have several people who have taken the time to understand this code who think it's a good solution to real-world problems, a few people who have reviewed it who aren't sure it's the best solution but haven't proposed another, and a few people who haven't reviewed it in detail but don't like it anyway. Why shouldn't we merge in this case? `git revert` is very cheap.
