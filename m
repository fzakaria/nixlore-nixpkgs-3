From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 13:00:04 +0000
Message-ID: <487497.c3860321668@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3860321668
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206130004.MnkNjZHNG1HfhH7UxhHtLKQfVq52Gw4UWLf36d7B4-k@z>

https://github.com/NixOS/nixpkgs/issues/55276 was one of the proposals to do the same with NSS modules. @erikarvstedt made a few attempts to add a (versioned) dlopen path for NSS. cc @Mic92 @edolstra, who were against that idea. Also cc @rnhmjoj due to https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1100071221.
