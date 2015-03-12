From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: use leaveDotGit as input for the hash, i.e. rebuild if it changes
Date: Thu, 12 Mar 2015 21:51:08 +0000
Message-ID: <6700.c78639466@nixpkgs.nixlore.dev>
In-Reply-To: <6700@nixpkgs.nixlore.dev>
References: <6700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6700#issuecomment-78639466
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the sha256 identical when you add the leaveDotGit or the fetchSubmodules arguments?

It wouldn't be, because the contents differs.  But there's no check, because the hash is fixed and provided.
