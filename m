From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projectm: adopt, Qt{4->5}, {2->3}1.0, patch rpath, clean-up closure
Date: Mon, 14 Oct 2019 22:51:23 +0000
Message-ID: <70433.c541964583@nixpkgs.nixlore.dev>
In-Reply-To: <70433@nixpkgs.nixlore.dev>
References: <70433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70433#issuecomment-541964583
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata This needed `wrapQtAppsHook`, I still not accustomed to bother with Nix runtime dependencies. On your system, it now must work.
