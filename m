From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There needs to be an automated tool to harvest the NVD vulnerability database and match it with the current nixpkgs tree.
Date: Fri, 06 Jan 2017 01:33:33 +0000
Message-ID: <20176.c270808090@nixpkgs.nixlore.dev>
In-Reply-To: <20176@nixpkgs.nixlore.dev>
References: <20176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20176#issuecomment-270808090
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I think with the developments and significant progress made in NixOS
security over the past few months makes this issue not worth the effort.

The "Publish" step is now more thoroughly automated (source code in the
security repo,) and so now I think we really hit all the NIST guidelines
out of the park.

Because of this, I'm closing this issue as WONTFIX.

FWIW The NVD database[0] is frequently very slow to update their
database. It is very common for issues to be sent through oss-security
ages before it arrives in MITRE / NVD / etc. I don't even click NVD
links from the LWN reports we look at, because they almost never have
information about the CVE yet.

This _is not_ a complaint about NVD. NVD is operated by people and
updated by people. The CVE databases and trackers need people to
contribute time and effort to keep it up to date. Looking back at older
issues, NVD is a hugely valuable resource. I would encourage anyone whe
is interested to look in to how to contribute and help in making this
database better.

---

Dan Connolly <notifications@github.com> writes:

> But I gather it has a more laid-back meaning here.

Instead it is in the more global scope of issues, not a "level 1
security issue". I agree it would be benefitial to be grading security
issues based on impact. Unfortunately, I can't commit to this effort
given my other commitments.
