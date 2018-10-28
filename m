From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: warn on rev archives, resolves #32999
Date: Sun, 28 Oct 2018 17:13:13 +0000
Message-ID: <48325.r169100873@nixpkgs.nixlore.dev>
In-Reply-To: <48325@nixpkgs.nixlore.dev>
References: <48325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48325#pullrequestreview-169100873
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Both `fetchzip` and `fetchFromGitThing` should continue to be usable in similar situations IMHO. That's not really an issue and it gives regular contributors some space for personal preferences.

The real issue is not letting someone use `fetchurl` and I think the warning message here is clear enough and to the point.
Basically saying "_fetchurl **no** -> fetchFromGitHub/Lab **yes**_"  leaves no room for confusion.

The `fetchzip` alternative can still be mentioned later in a PR review process if relevant.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
