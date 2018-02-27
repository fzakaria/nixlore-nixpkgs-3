From: "adolfogc" <adolfogc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Tue, 27 Feb 2018 05:29:00 +0000
Message-ID: <35800.c368752275@nixpkgs.nixlore.dev>
In-Reply-To: <35800@nixpkgs.nixlore.dev>
References: <35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35800#issuecomment-368752275
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try downloading these manually:
- https://fukuchi.org/works/qrencode/qrencode-4.0.0.tar.gz
- https://fukuchi.org/works/qrencode/qrencode-4.0.0.tar.gz.sha (SHA512)

Compute the downloaded tarball's SHA512 to verify it using the checksum published in Fukuchi's website, then compute its SHA1 and its SHA256 and compare them with those in the committed changes.
