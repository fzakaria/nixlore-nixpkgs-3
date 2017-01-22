From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 22 Jan 2017 17:22:14 +0000
Message-ID: <21822.c274344509@nixpkgs.nixlore.dev>
In-Reply-To: <21822@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#issuecomment-274344509
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, fine, in C-like langs, typecasting / type conversion can't be stated as a stand-alone expression, while `++` could.

Since version MUST start with a number, so I suppose it should inserted into the name attribute.
The point of this PR is to update the coq_HEAD version (making the package name properly formed, when it previously wasn't, is a side effect).
