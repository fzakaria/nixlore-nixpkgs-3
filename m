From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: Patch to fix CVE-2014-9157.
Date: Tue, 03 Mar 2015 05:46:51 +0000
Message-ID: <6625.c76890830@nixpkgs.nixlore.dev>
In-Reply-To: <6625@nixpkgs.nixlore.dev>
References: <6625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6625#issuecomment-76890830
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this causes many rebuilds, so I put up https://github.com/NixOS/nixpkgs/pull/6640 instead.

The Travis failure just says "No output has been received in the last 10 minutes, this potentially indicates a stalled build or something wrong with the build itself." after the very long list of packages that are going to be built. I'm not sure why.
