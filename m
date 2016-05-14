From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: patch 2.23 for CVE-2016-3075, CVE-2016-1234, CVE-2016-3706
Date: Sat, 14 May 2016 07:01:07 +0000
Message-ID: <15447.c219204996@nixpkgs.nixlore.dev>
In-Reply-To: <15447@nixpkgs.nixlore.dev>
References: <15447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15447#issuecomment-219204996
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like sourceware.org does have urls where the patches can be downloaded, but they don't apply cleanly without first removing the changes to the file _ChangeLog_. The other option would be to pull in every patch on the release/2.23/master branch. Looking back at the recent nixpkg history of glibc I didn't see a precedent for doing that, last time individual CVE patches were pulled in. That said, maybe pulling everything in is a better approach, I don't have a lot of experience with this.
