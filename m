From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'yi' is broken
Date: Tue, 26 Sep 2017 09:20:23 +0000
Message-ID: <28248.c332139100@nixpkgs.nixlore.dev>
In-Reply-To: <28248@nixpkgs.nixlore.dev>
References: <28248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28248#issuecomment-332139100
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found another terrible problem, yi-dynamic-configuration is version 0.16.0 on nixpkgs, and the rest of the yi related packages are still on 0.14 so that causes major breakage, because yi-dynamic-configuration-0.16.0 requires yi-core-0.16.0 which is not included in the nixpkgs. So every dynamic configuration is broken on nix.

See https://github.com/yi-editor/yi-editor.github.com/issues/21#issuecomment-332138962
