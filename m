From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Tue, 24 Nov 2026 12:24:23 +0000
Message-ID: <550761.c7131393531@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-7131393531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124122423.n4oJnMwVzAtc9NjuaKYO88-zBx7fd_cg1iTqMpy1b4c@z>

The problem with not using hooks is that when dependencies change, we might need to set more cmake flags instead of relying on the hooks and things work automatically. Also this is probably also relevant for cross compilation of programs using qt, right?
