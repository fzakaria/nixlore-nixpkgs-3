From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Fri, 31 Jan 2020 09:30:53 +0000
Message-ID: <75435.c580656794@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-580656794
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed an update with the latest content of the merge requests on GitLab.
I'm having trouble to add `libpam-wrapper` (A helper to test PAM modules added in latest upstream commits) into the python context (this C library is also building a Python library with it).
If somebody knows how to handle that specific case :).
