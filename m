From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add binary snapshots of GHC versions newer than 7.4.x for quicker bootstrapping
Date: Thu, 15 Dec 2016 22:53:33 +0000
Message-ID: <19926.c267468442@nixpkgs.nixlore.dev>
In-Reply-To: <19926@nixpkgs.nixlore.dev>
References: <19926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19926#issuecomment-267468442
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, we have enough parallel capability that shrinking the length of bootstrap is arguably more important than reducing redundancy among intermediate steps.

**edit** oh but in the context of this that means more binary blobs hmm.
