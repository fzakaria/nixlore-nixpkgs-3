From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.03] borgbackup: 1.1.9 -> 1.1.10
Date: Thu, 15 Aug 2019 11:03:18 +0000
Message-ID: <66656.c521604183@nixpkgs.nixlore.dev>
In-Reply-To: <66656@nixpkgs.nixlore.dev>
References: <66656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66656#issuecomment-521604183
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the policy on back ports is not really fixed. The nixpkgs manual does not clarify it and the [PR for RFC 29] (https://github.com/NixOS/rfcs/pull/29/files) was closed. This one [here](https://gist.github.com/grahamc/c60578c6e6928043d29a427361634df6) may serve as a guideline. In my reading a patch level update should not be automatically back ported unless it contains security bug fixes, the present version is broken, or has bugs that impairs it functionality. Someone saying "this patch level update fixes an annoying little bug" would be good enough for me. As part of the review process it is legitimate to ask why something should be back ported.  A link to the change log (or to the original PR on master) would also help here to judge what bugs are actually fixed.

@grahamc Do you have any comment on patch level update back ports?
