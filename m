From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Do not merge] Rust packaging
Date: Tue, 21 Oct 2014 17:47:30 +0000
Message-ID: <4568.c59967980@nixpkgs.nixlore.dev>
In-Reply-To: <4568@nixpkgs.nixlore.dev>
References: <4568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4568#issuecomment-59967980
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work!

From what I can tell it is looking good to me, but I'm not familiar with prefetch scripts or custom builders so unfortunately I can't provide better feedback...

Am I deducing correctly that the current problem with building cargo itself with buildRustPackage is that cargo is downloading native code library dependencies outside of "cargo fetch"?
