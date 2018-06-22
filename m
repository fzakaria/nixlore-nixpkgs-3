From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Fri, 22 Jun 2018 11:25:05 +0000
Message-ID: <41723.c399410706@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-399410706
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not really thing downgrading to an ancient versions of software is a good idea, just look at the NEWS file for the number of bugs fixed (including #34999). Moreover, if the goal is to allow unprivileged mount, choosing a library for general disk management is an overkill. Much simpler solutions exist and are already packaged (pmount).
