From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontforge-gtk: Add support for libspiro.
Date: Sun, 12 Feb 2017 13:40:18 +0000
Message-ID: <22521.c279219264@nixpkgs.nixlore.dev>
In-Reply-To: <22521@nixpkgs.nixlore.dev>
References: <22521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22521#issuecomment-279219264
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pdf2htmlEX should be fine with `fontforge`; I think I had suspected that some features would be enabled by switching to `-gtk` and then forgot to switch it back (I packaged it a while ago, so I don't remember my exact thought process).
