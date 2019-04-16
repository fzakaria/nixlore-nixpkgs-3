From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] patchutils: 0.3.3 -> 0.3.4, keep 0.3.3 for fetchpatch
Date: Tue, 16 Apr 2019 08:41:04 +0000
Message-ID: <59422.c483567602@nixpkgs.nixlore.dev>
In-Reply-To: <59422@nixpkgs.nixlore.dev>
References: <59422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59422#issuecomment-483567602
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into the earlier problem with `fetchpatch` again it is a good idea to try building `octoprint-plugins.m33-fio` and check whether the sources are fetched with different hashes.

https://github.com/NixOS/nixpkgs/issues/25154
