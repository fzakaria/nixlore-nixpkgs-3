From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jquery-ui: patch CVE-2016-7103.
Date: Fri, 13 Mar 2020 11:11:25 +0000
Message-ID: <82475.r374218675@nixpkgs.nixlore.dev>
In-Reply-To: <82475@nixpkgs.nixlore.dev>
References: <82475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82475#pullrequestreview-374218675
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am getting a hash mismatch when trying build this:
```
hash mismatch in fixed-output derivation '/nix/store/kk6yii77alc0rhyqd4qdv4hbr02s1n35-CVE-2016-7103':
  wanted: sha256:0ip563kz6lhwiims5djrxq3mvb7jx9yzkpsqxxhbi9n6qzz7y2az
  got:    sha256:1x8az6g804wnhfk3k96nipn8qj5i1dkjmiqffj9a70f271pxqcl2
```
