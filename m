From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added gimp development version
Date: Thu, 08 Jan 2015 20:42:56 +0000
Message-ID: <5647.c69245706@nixpkgs.nixlore.dev>
In-Reply-To: <5647@nixpkgs.nixlore.dev>
References: <5647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5647#issuecomment-69245706
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm...travis tells me that the sha256 hash is not correct but I can build it on my machine. Why?
`output path ‘/nix/store/j12nnmk68133mmc6z9j4bh9z261i244c-git-export’ should have r:sha256 hash ‘0llff710fbbpxwb4g1yp7pq2v6wqfdriilmsk930gh7cpa6mg33f’, instead has ‘06x919454v44w6vjakih9q014xzbnjh84db5lgrqqzsr9icg10bk’`

**update**:  I forgot to add `inherit rev` within `fetchgit`

Now travis tells: 

```
The log length has exceeded the limit of 4 Megabytes (this usually means that test suite is raising the same exception over and over).

The build has been terminated.
```
