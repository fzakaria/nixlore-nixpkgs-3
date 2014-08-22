From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lens 4 4 update
Date: Fri, 22 Aug 2014 10:30:29 +0000
Message-ID: <3718.c53046040@nixpkgs.nixlore.dev>
In-Reply-To: <3718@nixpkgs.nixlore.dev>
References: <3718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3718#issuecomment-53046040
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I think it's okay to break some packages with an important update like `lens`. It's unavoidable, and those errors can be fixed over time. Allso, other people can contribute fixes for the packages they care about. We should just avoid breaking a great number of super popular packages all at once. :-)

This particular update is somewhere in the middle, IMHO. It breaks some important packages, like diagramms and yi. At the same time, diagrams breaks, like, all the time, no matter what you do, so I've come to shrug that off when it happens. Not sure about yi, though.
