From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Mon, 21 May 2018 08:37:12 +0000
Message-ID: <37316.c390590402@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-390590402
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make this work on 1.3.0, use [this commit](https://github.com/magnetophon/nixpkgs/commit/751b66f302cb6d1dc1ce903a7c2557c7d1938bee).
[This line](https://github.com/magnetophon/nixpkgs/commit/751b66f302cb6d1dc1ce903a7c2557c7d1938bee#diff-a9016aea8de4ccdec390bd78db8e59f4R10) has ``message, `` added.
