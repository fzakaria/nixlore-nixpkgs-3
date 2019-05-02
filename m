From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.13 -> 1.5.14
Date: Thu, 02 May 2019 17:22:10 +0000
Message-ID: <60629.c488758273@nixpkgs.nixlore.dev>
In-Reply-To: <60629@nixpkgs.nixlore.dev>
References: <60629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60629#issuecomment-488758273
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release also fixes a medium CVE hence the sec label:
\+ https://www.saucs.com/cve/CVE-2019-11596
\+ https://github.com/memcached/memcached/issues/474

Worst impact is a denial of service (segfault) so I don't think it warrants a backport.
