From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlFull: Add http2Support for darwin
Date: Tue, 06 Feb 2018 15:22:50 +0000
Message-ID: <34339.c363455639@nixpkgs.nixlore.dev>
In-Reply-To: <34339@nixpkgs.nixlore.dev>
References: <34339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34339#issuecomment-363455639
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdarnell I think if you just remove the `!stdenv.isDarwin` from curl's top level expression, that might rebuild a bunch of stuff but should get the curl to be equivalent on all platforms.
