From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move from GitHub long-term
Date: Sat, 19 Mar 2022 18:18:57 +0000
Message-ID: <41448.c1073057137@nixpkgs.nixlore.dev>
In-Reply-To: <41448@nixpkgs.nixlore.dev>
References: <41448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-1073057137
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to mention, for future reference, that github now forces users to use their web UI if they want to interact with pull requests and bugs in large projects.  The github API for these features works only in theory; the author of git-bug has found it too fragile for everyday use on large projects like nixpkgs:

https://github.com/MichaelMure/git-bug/issues/749#issuecomment-1072991272

We should be aware that by selecting a cloud-web platform, people are prevented from choosing a plain-text user interface.  The converse is not true: it's quite easy to build a web UI on top of kerneldev-like workflows; sourcehut (https://sr.ht) does exactly this.

I think this asymmetry is the main issue, and which particular corporation owns github is sort of a distraction.  I bear no ill will towards Microsoft; this is a problem with cloud companies in general and I think we'd run into it no matter who owned github.  Bringing github's ownership into the discussion facilitates mischaracterization of those who object to UI-lockin as "simply Microsoft-haters" or something else dismissive like that.

> Closing as this issue as discussions better belong on Discourse. We actually had a similar thread over here: https://discourse.nixos.org/t/github-was-purchased-by-microsoft/313/39

@zimbatm, you've blocked new comments in that thread.  Would you care to link to a different one where people can still comment?  It would be nice to be able to discuss this issue in a thread where which particular entity owns github is explicitly off-topic.  I think you'd get a higher signal-to-noise ratio.
