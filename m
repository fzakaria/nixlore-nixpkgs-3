From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we make it easier to make a derivation with no source?
Date: Tue, 09 Nov 2021 10:39:23 +0000
Message-ID: <23099.c964024407@nixpkgs.nixlore.dev>
In-Reply-To: <23099@nixpkgs.nixlore.dev>
References: <23099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23099#issuecomment-964024407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a top google result I think it is important to point out some changes:

- Overwriting phases is an anti pattern and not allowed for normal packages in nixpkgs.
- Please use ``dontUnpack = true;`` instead of ``unpackPhase = "true";``.
