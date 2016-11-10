From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 8
Date: Thu, 10 Nov 2016 02:07:37 +0000
Message-ID: <20274.c259583001@nixpkgs.nixlore.dev>
In-Reply-To: <20274@nixpkgs.nixlore.dev>
References: <20274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20274#issuecomment-259583001
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#705671 libwebp: integer overflows

Vulnerable code (examples/giflib.c) is not present in our version of libwebp. https://chromium-review.googlesource.com/#/c/396007/
