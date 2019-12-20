From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 79: sudo-1.8.28: 1 advisory
Date: Fri, 20 Dec 2019 00:26:35 +0000
Message-ID: <76035.c567735929@nixpkgs.nixlore.dev>
In-Reply-To: <76035@nixpkgs.nixlore.dev>
References: <76035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76035#issuecomment-567735929
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus this cve was dismissed by upstream and other distributions:
- https://salsa.debian.org/security-tracker-team/security-tracker/commit/90e4073ed312e5f38ae184732d05e5181c1476ed
- https://bugzilla.redhat.com/show_bug.cgi?id=1771690

It was previously reported in https://github.com/NixOS/nixpkgs/issues/75503 and closed; is there a way to disable its report in future vulnerability roundups?
