From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: update sha256
Date: Thu, 10 Nov 2016 12:15:57 +0000
Message-ID: <20307.c259675653@nixpkgs.nixlore.dev>
In-Reply-To: <20307@nixpkgs.nixlore.dev>
References: <20307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20307#issuecomment-259675653
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you looked into why? The checksums are supposed to protect against tampering, but that is negated if we blindly update the checksum whenever it changes.
