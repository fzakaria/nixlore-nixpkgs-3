From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] berd: init at 0.6.5
Date: Wed, 30 Dec 2026 16:21:52 +0000
Message-ID: <580616.r6563161101@nixpkgs.nixlore.dev>
In-Reply-To: <580616@nixpkgs.nixlore.dev>
References: <580616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580616#pullrequestreview-6563161101
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can’t speak to the Tauri stuff, but the Swift part looks fine.

`SWIFT_RS_CLANG` could be defined as `lib.getExe stdenv.cc`, but it’s not something we do consistently in Nixpkgs currently, so I don’t want to drag this out further by asking for my changes.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
