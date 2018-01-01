From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update a bunch (148+) of homepages (permanent redirect problems as found by repology)
Date: Mon, 01 Jan 2018 06:12:34 +0000
Message-ID: <33263.c354638333@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263#issuecomment-354638333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last, I would like to know if there's already some guidelines for commits made with automated tools.

I don't think we really have them.  The style of these commits looks good to me.  I'm not sure whether to take this way of many commits or a single big treewide commit.

EDIT: in case a source download breaks (due to this), we won't see it on Hydra, at least not soon enough, but the risk+damage seems rather low.
