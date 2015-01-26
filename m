From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hostname to /etc/hosts
Date: Mon, 26 Jan 2015 12:35:49 +0000
Message-ID: <5986.c71454359@nixpkgs.nixlore.dev>
In-Reply-To: <5986@nixpkgs.nixlore.dev>
References: <5986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5986#issuecomment-71454359
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting myhostname before dns indeed fixes the problem. Should I swap their order and push it to nixpkgs ?
