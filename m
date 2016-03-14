From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: simplify packaging
Date: Mon, 14 Mar 2016 12:46:56 +0000
Message-ID: <13848.c196295308@nixpkgs.nixlore.dev>
In-Reply-To: <13848@nixpkgs.nixlore.dev>
References: <13848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13848#issuecomment-196295308
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we still need curl at all during bootstrap given e6f61b4cf33887a9231a12e8c766404139a277d8?

How much more bloated does the curl closure become by enabling all features?
