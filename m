From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: properly fix permissions issue by in postStart
Date: Tue, 01 Apr 2014 01:10:27 +0000
Message-ID: <2081.c39160965@nixpkgs.nixlore.dev>
In-Reply-To: <2081@nixpkgs.nixlore.dev>
References: <2081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2081#issuecomment-39160965
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we at least merge this now so postgres installs on NixOS aren't broken?
I'll get the common fix in later.

> On 1 êâ³ò. 2014, at 09:04, Shea Levy notifications@github.com wrote:
> 
> So can we close this and #2058 in favor of a solution without ExecStartPre that uses a serviceDirectories option or some such?
> 
> —
> Reply to this email directly or view it on GitHub.
