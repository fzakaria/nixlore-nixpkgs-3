From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Fri, 13 Sep 2019 08:23:12 +0000
Message-ID: <66496.c531147431@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-531147431
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this PR is at least tangential to the module discussion, but I don't want to accidentally imply that the module supports the versions of kubernetes in nixpkgs proper if we decide to keep on only supporting a single version. It might just require a bit more documentation.

That said, now that I've been sort of forced to think about it, I am opposed to this PR in its entirety and think we should only keep the latest version in nixpkgs. If users have specific needs for older software, they can go ahead and override as needed.
