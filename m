From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: doCheck: add the special case of 'buildPython*'
Date: Wed, 13 Feb 2019 14:24:01 +0000
Message-ID: <55541.r203235797@nixpkgs.nixlore.dev>
In-Reply-To: <55541@nixpkgs.nixlore.dev>
References: <55541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55541#pullrequestreview-203235797
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think it should be mentioned in the `stdenv` part. `buildPython*` is just a function that calls `stdenv` but with potentially different attribute values. We do that in many places. I'm of the opinion that `Take a note for special cases` is sufficient. Details regarding `buildPython*` can be found in its own section.
