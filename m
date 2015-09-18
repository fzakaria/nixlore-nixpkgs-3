From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs repo is getting unreasonably large
Date: Fri, 18 Sep 2015 10:50:19 +0000
Message-ID: <9907.c141416655@nixpkgs.nixlore.dev>
In-Reply-To: <9907@nixpkgs.nixlore.dev>
References: <9907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9907#issuecomment-141416655
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we can split the current history into two parts: from first commit to commit X, and from commit X to today. Nixpkgs master will be only the last part, and the older part will be in a different repository.

If one wants to have the whole history, she can cherry-pick all the commits of nixpkgs master on top of the older history.
