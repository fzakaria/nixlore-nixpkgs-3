From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python314Packages.paddleocr: refuses to use python 3.14
Date: Tue, 15 Dec 2026 00:29:45 +0000
Message-ID: <602586.c7718752708@nixpkgs.nixlore.dev>
In-Reply-To: <602586@nixpkgs.nixlore.dev>
References: <602586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602586#issuecomment-7718752708
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

additionally, `python3.13-modelscope-1.39.1` has a CVE and should not be used, but is pulled in when using the 3.13 version
