From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: automagically format the docs
Date: Tue, 01 May 2018 20:26:13 +0000
Message-ID: <39700.c385779575@nixpkgs.nixlore.dev>
In-Reply-To: <39700@nixpkgs.nixlore.dev>
References: <39700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39700#issuecomment-385779575
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for open PRs, they should be solvable after this reformat as well &ndash; they can run the formatting tool on the old state and just verify the diff against the newly formatted master.

I suppose 18.03 cherry-picks of docs will also find some way, and I don't expect many of them.  In the "worst" case we can just run the reformating on all docs in 18.03 as well, as that doesn't seem as such a breaking change :-)
