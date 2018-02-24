From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cocoa problems when trying to build gst-plugins-bad-1.12.3 on macOS / Darwin
Date: Sat, 24 Feb 2018 17:05:19 +0000
Message-ID: <35322.c368242795@nixpkgs.nixlore.dev>
In-Reply-To: <35322@nixpkgs.nixlore.dev>
References: <35322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35322#issuecomment-368242795
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compared Apple SDK headers included in Nix and the newest in macOS. The headers are too old to be able to build gst-plugins-bad with Cocoa enabled.
