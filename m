From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build scikitlearn
Date: Sat, 24 Feb 2018 09:08:38 +0000
Message-ID: <29780.c368213667@nixpkgs.nixlore.dev>
In-Reply-To: <29780@nixpkgs.nixlore.dev>
References: <29780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29780#issuecomment-368213667
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timsears It is related in that it is the same package and in both cases failing tests caused the package to fail to build. But the actual test cases look completely different. I will help you sort out the tests in the other ticket.

Also this issue has been fixed in the stable channel by updating the upstream version. @adfaure could you please close the ticket?
