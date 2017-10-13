From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Fri, 13 Oct 2017 06:34:41 +0000
Message-ID: <30088.c336363388@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-336363388
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 why would we still need the rust registry with cargo-vendor?  I was also hoping that cargo-vendor might be more reproducible as it just stores the sources with minimal meta data (checksum).
