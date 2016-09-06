From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11 fixes from master to release-16.03
Date: Tue, 06 Sep 2016 11:13:59 +0000
Message-ID: <18330.c244920140@nixpkgs.nixlore.dev>
In-Reply-To: <18330@nixpkgs.nixlore.dev>
References: <18330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18330#issuecomment-244920140
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's sort of important to keep the stable releases _working_.

In this case, that should probably have meant not changing the kernel. Do like the other distributions, and backport any security fixes.
