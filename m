From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add python3 support to pythonPackages
Date: Sun, 28 Jul 2013 09:37:55 +0000
Message-ID: <786.c21679799@nixpkgs.nixlore.dev>
In-Reply-To: <786@nixpkgs.nixlore.dev>
References: <786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/786#issuecomment-21679799
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have played around, quite a few packages work flawlessly with python3 this way. Most of the time unittest2 is the problem, since it has separate distribution for py3k (we just have to package it correctly).
