From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 15 Jun 2020 02:05:34 +0000
Message-ID: <66601.c643864192@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-643864192
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu Offloading seems to work well for me (I tested on 20.30 with your backport #86094 applied).

But even in offload mode, resume-from-suspend still does not work: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-643864085
