From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lumail: 2.9 -> 3.1
Date: Sun, 11 Mar 2018 13:21:14 +0000
Message-ID: <32710.c372115119@nixpkgs.nixlore.dev>
In-Reply-To: <32710@nixpkgs.nixlore.dev>
References: <32710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32710#issuecomment-372115119
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge. Found a bug.

---

The lua libs seem not to be loaded. I cannot use "loadstring" for example. Something is wrong.
Filed at https://github.com/lumail/lumail/issues/348 for confirmation.
