From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moved myhostname before dns in nsswitch
Date: Tue, 27 Jan 2015 13:48:28 +0000
Message-ID: <6004.c71649735@nixpkgs.nixlore.dev>
In-Reply-To: <6004@nixpkgs.nixlore.dev>
References: <6004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6004#issuecomment-71649735
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ideal would be to get to the root cause, namely, why does the DNS lookup of the hostname take so long? But otherwise, it's probably best to do it locally for now (i.e. by setting `networking.extraHosts`).
