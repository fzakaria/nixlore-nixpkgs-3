From: "micgor32" <micgor32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Fri, 25 Dec 2026 20:00:59 +0000
Message-ID: <605331.c8075203626@nixpkgs.nixlore.dev>
In-Reply-To: <605331@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#issuecomment-8075203626
X-GitHub-Login: micgor32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

once https://github.com/ggml-org/llama.cpp/pull/35084 is merged, we could use the shaderc from nixpkgs again instead of the refs pinned upstream in sources.json.
