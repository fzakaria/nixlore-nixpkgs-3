From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-gflags: 2.0 -> 3.1.1
Date: Mon, 26 Jun 2017 08:25:18 +0000
Message-ID: <26858.c310994953@nixpkgs.nixlore.dev>
In-Reply-To: <26858@nixpkgs.nixlore.dev>
References: <26858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26858#issuecomment-310994953
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have quite a few applications require gflags.
It might make sense to keep both major releases 2.x and 3.x, because of breaking changes:
https://github.com/google/python-gflags/blob/master/ChangeLog#L66

This means I have not tested, if our packages also support the new version.
