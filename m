From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: fix packaging errors
Date: Fri, 14 Apr 2017 14:56:33 +0000
Message-ID: <24896.c294168173@nixpkgs.nixlore.dev>
In-Reply-To: <24896@nixpkgs.nixlore.dev>
References: <24896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24896#issuecomment-294168173
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weren't these things fixed on master? If so, please use "git cherry-pick -x" so that we know where it came from (and that it doesn't need to be forward ported to master).

And if this _isn't_ fixed on master, i think we should fix it there first, then backport.
