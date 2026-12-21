From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Mon, 21 Dec 2026 10:27:24 +0000
Message-ID: <560711.c7909078182@nixpkgs.nixlore.dev>
In-Reply-To: <560711@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#issuecomment-7909078182
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221102724.okJMaWZBLI0DlkG3GqxOVEQgXVR_GV6eqkm2-dioGF0@z>

@doronbehar I don't have access to a darwin machine for testing, but the update I just made should help (`__darwinAllowLocalNetworking = true;`).
