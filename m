From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.43.0 -> 1.44.6, fixes CVE-2019-1010238
Date: Tue, 22 Oct 2019 12:17:12 +0000
Message-ID: <71571.c544933933@nixpkgs.nixlore.dev>
In-Reply-To: <71571@nixpkgs.nixlore.dev>
References: <71571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71571#issuecomment-544933933
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I arrived at similar conclusions. I assune nobody feels overly enthusiastic about patching pango or being stuck witj an old version for all nixpkgs. should we consider splitting out a legacy version for pygtk and the possibly other cases until maybe sth moves upstream?

@7c6f434c: I think we probably should revert if we dont want to propagate all that pygtk breakage.
