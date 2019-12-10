From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook without GST (or GRL): makeWrapper doesn't understand the arg GI_TYPELIB_PATH
Date: Tue, 10 Dec 2019 16:22:48 +0000
Message-ID: <75443.c564112596@nixpkgs.nixlore.dev>
In-Reply-To: <75443@nixpkgs.nixlore.dev>
References: <75443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75443#issuecomment-564112596
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT:** No, the nixos-unstable channel build has that commit, still breaks

Hmm, trying to link the `wrap-gapps-hook.sh` file leads me to https://github.com/NixOS/nixpkgs/commit/22a216849bf82ec65e3de86b7ea30e9c6b11efa4#diff-c90743a6f7cfce0259c1e97010a37bdb which might fix it.
