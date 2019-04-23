From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Tue, 23 Apr 2019 01:09:11 +0000
Message-ID: <60019.c485604778@nixpkgs.nixlore.dev>
In-Reply-To: <60019@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#issuecomment-485604778
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we might want some `mkRemovedOptionModule` here. There might still be some users who update from older releases who use this service, and it's good practice to not remove options without adding one of those.

Fair. Addressed in latest commit.
