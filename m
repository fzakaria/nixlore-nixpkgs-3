From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious failed mount units block other services from starting
Date: Mon, 28 Apr 2014 15:09:40 +0000
Message-ID: <2362.c41569843@nixpkgs.nixlore.dev>
In-Reply-To: <2362@nixpkgs.nixlore.dev>
References: <2362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2362#issuecomment-41569843
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hasn't failed, it's inactive+dead due to a failing condition. Systemd has a bunch of units for file systems that the user may not have, but they shouldn't cause a problem.
