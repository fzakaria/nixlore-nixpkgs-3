From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: Increase startup timeout
Date: Wed, 07 Sep 2016 11:05:47 +0000
Message-ID: <18377.c245247868@nixpkgs.nixlore.dev>
In-Reply-To: <18377@nixpkgs.nixlore.dev>
References: <18377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18377#issuecomment-245247868
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better to only change this for the tests. Now it also increases the timeout for production use.
