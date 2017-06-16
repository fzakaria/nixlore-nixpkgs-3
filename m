From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellWithDicts: create derivation with aspell and selected dictionaries
Date: Fri, 16 Jun 2017 12:06:59 +0000
Message-ID: <26622.c309009866@nixpkgs.nixlore.dev>
In-Reply-To: <26622@nixpkgs.nixlore.dev>
References: <26622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26622#issuecomment-309009866
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you consider making the dictionaries directory a separate derivation?

Yes, if I understand you correctly. My idea was to have then two derivations, one with wrappers pointing to the other consisting of symlinks to the dicts.

> We may choose to create only symbolic links for the dictionaries and then wrappers for the executables.
