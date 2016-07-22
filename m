From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sct: Updated sha256 in default.nix
Date: Fri, 22 Jul 2016 11:20:49 +0000
Message-ID: <17163.c234519590@nixpkgs.nixlore.dev>
In-Reply-To: <17163@nixpkgs.nixlore.dev>
References: <17163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17163#issuecomment-234519590
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, it'd be good to have some more information, checksums are useless if we simply update them whenever they change unexpectedly. Now, in this case, we're dealing with an unversioned source file served over HTTP, so I guess it's futile to hope for a stable checksum. I looked at the source file, nothing obviously malicious.
