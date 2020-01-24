From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge pull request #78392 from Mic92/kresd-doh
Date: Fri, 24 Jan 2020 08:31:35 +0000
Message-ID: <78392.r347804813@nixpkgs.nixlore.dev>
In-Reply-To: <78392@nixpkgs.nixlore.dev>
References: <78392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78392#pullrequestreview-347804813
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems good.  As you noticed, [the socket units are going away soon](https://github.com/CZ-NIC/knot-resolver/commit/df441603a95b69de996977259b93296e567183ae#commitcomment-36938095), so the implementation will need to change anyway &ndash; but adding another "socket kind" doesn't make a significant difference to the transition.

@andir: we talked about DoH, but I expect you don't object adding this (in principle).

Even [Windows announced DoH plans](https://techcommunity.microsoft.com/t5/networking-blog/windows-will-improve-user-privacy-with-dns-over-https/ba-p/1014229) (Chrome-style auto-upgrade for now, with DoT perhaps later), so I understand many will need to plan providing a DoH service.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
