From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandas: don't propagate cython dependency
Date: Thu, 14 Feb 2019 09:14:52 +0000
Message-ID: <55745.c463551550@nixpkgs.nixlore.dev>
In-Reply-To: <55745@nixpkgs.nixlore.dev>
References: <55745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55745#issuecomment-463551550
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, right. Noticed the PR doesn't make anything worse ad didn't think about cross-builds (which had the same problem before). Thanks.
