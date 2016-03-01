From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-16.03 branch
Date: Tue, 01 Mar 2016 22:26:52 +0000
Message-ID: <13559.c190934663@nixpkgs.nixlore.dev>
In-Reply-To: <13559@nixpkgs.nixlore.dev>
References: <13559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13559#issuecomment-190934663
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce on 15.09, and I can't switch to 16.03 now, because I'm in the middle of a project.

The error is: `<command-line>:0:1: error: macro names must be identifiers` .
I have no idea how to troubleshoot that.

If wanted, I could do a PR with faust1 as the default, and see if that builds???

@pmahoney Do you have ideas?
