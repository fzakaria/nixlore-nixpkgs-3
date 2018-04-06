From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Fri, 06 Apr 2018 11:30:40 +0000
Message-ID: <37401.c379226417@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-379226417
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I don't think there's a path to consensus here, and I don't know who should make the call, but I think the arguments on either side are clear.

Speaking only for myself, given that the confusion here is not hypothetical and that there is some ambiguity even in official sources, we should err on the side of clarity over uniformity. I'm fine with aarch32 or arm32 or 32BitArm, very weakly leaning toward the first given that it is official nomenclature. I don't think exactly matching the naming conventions of other distros matters that much.
