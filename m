From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Tue, 20 Jun 2017 16:32:41 +0000
Message-ID: <26287.c309815133@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#issuecomment-309815133
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this patchset to use zipped packages instead -- sorry for the delay, life gets into the way :D. To me it looks a step back: zipped packages are much less intuitive and composable. Compare for example https://github.com/abbradar/nixpkgs/commit/9bd3dd503b71e50fc00d6155d50c465fd1d6dc89 and https://github.com/NixOS/nixpkgs/pull/26287/commits/388a94200d4fc3a97b5339c933c8b8cfd803a94d. Still, this seems an improvement over what we have now, so if others approve this approach I'll continue the work (see TODO list above).
