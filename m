From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Sat, 27 Oct 2018 16:41:00 +0000
Message-ID: <47306.c433635884@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#issuecomment-433635884
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b Taking a look at the full log I see rustc timing out. Is that related to my change, or is that a rustc issue?

   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.30.0-src/src/libsyntax_ext)
   Compiling rustc_metadata_utils v0.0.0 (file:///build/rustc-1.30.0-src/src/librustc_metadata_utils)
   Compiling rustc_typeck v0.0.0 (file:///build/rustc-1.30.0-src/src/librustc_typeck)
building of '/nix/store/j1yzzw5jg9dpxlrcp5mj8awfgh755byb-rustc-1.30.0.drv' timed out after 3600 seconds
