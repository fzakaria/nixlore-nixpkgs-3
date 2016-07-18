From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: 1.0.6 -> 1.6.9
Date: Mon, 18 Jul 2016 11:36:06 +0000
Message-ID: <17060.c233305635@nixpkgs.nixlore.dev>
In-Reply-To: <17060@nixpkgs.nixlore.dev>
References: <17060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17060#issuecomment-233305635
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@binarin: I don't think there is a standard place for that. A repo under your name is fine by me, but I cannot speak for others. I guess it's either that or allow arduino to manage package/library lists in $HOME. I don't know what makes more sense, and what is more work.

Does the package/library lists allow selecting particular versions? Or is it always fetching "latest and greatest"? If the latter, I guess letting arduino manage stuff in $HOME will make reproducible builds impossible. (How to ensure that a project built today will work 6 months from now?)
