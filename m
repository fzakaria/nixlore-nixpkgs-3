From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 01:22:49 +0000
Message-ID: <51091.c441862112@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-441862112
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary of ofborg's messages as their status is currently confused with 3 calls, for later reference:
 * `php71` and `php72` builds passed for `x86_64-linux`
 * `php71` and  `php72` builds are still pending for `aarch64-linux` and `x86_64-darwin`
 * `owncloud` and `elk` failed with a “Success” error message on `x86_64-darwin` (I don't think it's a big deal, it's nixos tests anyway, but it's kind of weird)
 * `owncloud` and `elk` are still pending on `aarch64-linux` and `x86_64-linux`
