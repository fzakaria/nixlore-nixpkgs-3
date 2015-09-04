From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove desktopManagerHandlesLidAndPower
Date: Fri, 04 Sep 2015 15:41:26 +0000
Message-ID: <9642.c137771750@nixpkgs.nixlore.dev>
In-Reply-To: <9642@nixpkgs.nixlore.dev>
References: <9642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9642#issuecomment-137771750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the meaning of the mis-design was that one couldn't have per-DE config of this, e.g. switch between KDE and GNOME. That use case is obsolete now, as the PR suggests.

(off topic) As for that ESR post, I mainly see the problem in lack of _reasonable_ default settings (in some projects). The breadth of options comes naturally from the breath of preferences of all the contributors and users, and I find it a hallmark of the ecosystem, as it allows better sharing of effort &ndash; otherwise the unsatisfied ones would go elsewhere and fragment even more.
