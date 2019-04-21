From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Sun, 21 Apr 2019 19:46:01 +0000
Message-ID: <54525.c485277601@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-485277601
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we move ahead with this for now while working on #44047?

I'm moving ahead with that. The only remaining work is to find and remove any ad hoc Qt wrappers that application maintainers have created. I think I have found most of them.

BTW, it's not clear to me that #44047 helps the situation with out-of-tree applications, but we can address that issue elsewhere.
