From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.1.0 -> 3.2.0 (with caveats)
Date: Tue, 24 Jan 2017 13:31:26 +0000
Message-ID: <21552.c274802947@nixpkgs.nixlore.dev>
In-Reply-To: <21552@nixpkgs.nixlore.dev>
References: <21552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21552#issuecomment-274802947
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I didn't know about your PR so I made one myself in #22084. My PR makes sure that the files that would be downloaded during the build are fetched to the nix store.
