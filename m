From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: fix to include lxd-images
Date: Tue, 01 Sep 2015 18:16:12 +0000
Message-ID: <9552.c136816455@nixpkgs.nixlore.dev>
In-Reply-To: <9552@nixpkgs.nixlore.dev>
References: <9552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9552#issuecomment-136816455
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You still likely need to wrap the program using patchShebangs or
wrapPythonProgram

On Tue, Sep 1, 2015, 11:15 Robin Gloster notifications@github.com wrote:

> Fixed
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9552#issuecomment-136816244.
