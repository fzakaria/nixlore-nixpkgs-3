From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] filezilla: 3.31.0 -> 3.40.0, libfilezilla: 0.13.0 -> 0.15.1
Date: Tue, 05 Mar 2019 14:35:03 +0000
Message-ID: <56883.c469702223@nixpkgs.nixlore.dev>
In-Reply-To: <56883@nixpkgs.nixlore.dev>
References: <56883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56883#issuecomment-469702223
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tokudan I could push my changes here or start a new PR, let me know if it is OK to edit your PR commits.

The changes simplify things quite, but FileZilla still segfaults. I forgot to add the last message I see once it segfaults:

> /nix/store/h6f31s0hlf8kp10ji4pgfxblh59cy97v-wxwidgets-3.0.4/include/wx-3.0/wx/object.h(160): assert "wxDynamicCast(ptr, T)" failed in wxCheckCast(): wxStaticCast() used incorrectly
