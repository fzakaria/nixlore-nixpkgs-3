From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.44.0 -> 3.15.0
Date: Sun, 15 Mar 2026 14:21:12 +0000
Message-ID: <492506.c4063089947@nixpkgs.nixlore.dev>
In-Reply-To: <492506@nixpkgs.nixlore.dev>
References: <492506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492506#issuecomment-4063089947
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260315142112.EGoE9scg-aQrYnNDHzM-cuZuP2S3Th5biKPdKnxfewE@z>

I investigated this a bit more and found that instead of patching, we can also fix the build by building both opentelemetry-cpp and this library with c++20.

I opened https://github.com/NixOS/nixpkgs/pull/500088, which should be merged first.
