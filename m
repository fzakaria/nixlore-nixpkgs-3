From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: disable HTTP/2 support
Date: Wed, 23 Nov 2016 13:12:01 +0000
Message-ID: <20639.c262509040@nixpkgs.nixlore.dev>
In-Reply-To: <20639@nixpkgs.nixlore.dev>
References: <20639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20639#issuecomment-262509040
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar The patch https://github.com/curl/curl/commit/a4d888857ede39a8e2aa5f961048c6362d3a5377 mentioned there fixes curl performance for me. Should we just include that patch?
