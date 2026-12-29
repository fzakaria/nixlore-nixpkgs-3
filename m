From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.14.1 -> 0.14.3
Date: Tue, 29 Dec 2026 14:15:24 +0000
Message-ID: <606374.c8188387410@nixpkgs.nixlore.dev>
In-Reply-To: <606374@nixpkgs.nixlore.dev>
References: <606374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606374#issuecomment-8188387410
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deploying this version I've noticed problems with opentelemetry such as `cannot import name 'HTTPX2ClientInstrumentor' from   `. I am investigating, possibly modify the test to include telemetry.
