From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amarok icons are missing.
Date: Thu, 04 Jun 2020 05:39:57 +0000
Message-ID: <10419.c638614106@nixpkgs.nixlore.dev>
In-Reply-To: <10419@nixpkgs.nixlore.dev>
References: <10419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10419#issuecomment-638614106
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's expecting to find the icons in the global environment - it's basically an impurity. I'm realistically not going to be working on this but it's very much a legit issue.
