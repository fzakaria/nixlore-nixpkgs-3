From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 22:36:44 +0000
Message-ID: <88950.c634316916@nixpkgs.nixlore.dev>
In-Reply-To: <88950@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#issuecomment-634316916
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak Oh,I thought I *had* checked for other PRs, sorry!
I incorporated most of your changes, but yours has the same issue as @veprbl 's: it replaces ardour5 when installing 6, which what I wanted to avoid, see the commit message about the new latency compensation.
What do you suggest?
