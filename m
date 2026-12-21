From: "Shrub24" <Shrub24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] codexbar: add Linux support, 0.76.0 -> 0.87.0
Date: Mon, 21 Dec 2026 12:06:02 +0000
Message-ID: <581605.c7911428787@nixpkgs.nixlore.dev>
In-Reply-To: <581605@nixpkgs.nixlore.dev>
References: <581605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581605#issuecomment-7911428787
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221120602.cG5CgkZiEbVz5rDctGJ0reP32j_oknJQnAq1ygwgnnM@z>

Thank you @FliegendeWurst - this failed due to changes in #599253 (the fetcher pulls binary targets now). I've rebased onto master, updated the hashes, removed the Sparkle workaround and verified it builds now.
