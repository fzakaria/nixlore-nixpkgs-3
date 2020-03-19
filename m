From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:37:44 +0000
Message-ID: <82932.c601107933@nixpkgs.nixlore.dev>
In-Reply-To: <82932@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#issuecomment-601107933
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is evaluation failure caused by a merge problem, or by the original revision being broken?

this is a bug in the rnix parser that needs to be fixed. It looks like it's not parsing URLs exactly the same way yet and `https://git-ssb.celehner.com/%25n92DiQh7ietE%2BR%2BX%2FI403LQoyf2DtR3WQfCkDKlheQU%3D.sha256` is causing the problem.
