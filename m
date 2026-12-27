From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: 1.13.0 -> 1.14.0
Date: Sun, 27 Dec 2026 20:15:17 +0000
Message-ID: <607799.r6523517071@nixpkgs.nixlore.dev>
In-Reply-To: <607799@nixpkgs.nixlore.dev>
References: <607799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607799#pullrequestreview-6523517071
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, one note is upstream is now using DBusActivatable=true in .desktop, and that breaks https://github.com/AlexanderVanhee/Gradia/issues/406, and fixed in https://github.com/AlexanderVanhee/Gradia/pull/425, so we may want to flip that back to false or wait for the next release.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
