From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph v10 support
Date: Sun, 07 Jan 2018 14:33:53 +0000
Message-ID: <26236.c355826742@nixpkgs.nixlore.dev>
In-Reply-To: <26236@nixpkgs.nixlore.dev>
References: <26236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26236#issuecomment-355826742
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it will cost me to much time to understand the build process of ceph, and I do not know python, which both is necessary to write a good enough PR. So I am sorry that I am not competent to write a PR for new ceph version.

So I recently give up compile ceph on NixOS, and depend on rkt and ceph/daemon docker image to use ceph on NixOS.
