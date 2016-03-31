From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add openssh as a runtime dependency
Date: Thu, 31 Mar 2016 17:07:06 +0000
Message-ID: <14207.c204025111@nixpkgs.nixlore.dev>
In-Reply-To: <14207@nixpkgs.nixlore.dev>
References: <14207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14207#issuecomment-204025111
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm The issue is having a _different_ openssh installed, not having it not installed at all. And that argument actually works the other way: given that every git user is likely to have openssh installed, there's no need to add it to git's closure.
