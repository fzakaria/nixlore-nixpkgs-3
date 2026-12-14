From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octave packages/fix audio tests
Date: Mon, 14 Dec 2026 04:04:25 +0000
Message-ID: <602173.c7687179649@nixpkgs.nixlore.dev>
In-Reply-To: <602173@nixpkgs.nixlore.dev>
References: <602173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602173#issuecomment-7687179649
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the `passthru.test` unit tests bundled with `octavePackages.audio` attempt to open a sound-outputting device in the build environment, which may not exist.
