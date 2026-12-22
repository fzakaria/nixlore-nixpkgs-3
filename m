From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Tue, 22 Dec 2026 18:39:24 +0000
Message-ID: <605331.c7963117945@nixpkgs.nixlore.dev>
In-Reply-To: <605331@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#issuecomment-7963117945
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222183924.uWqkZEKzY9FuZd7ZcieOapDrECglJPeYQz7_dDv6P7g@z>

Personally, I feel _not_ using nixpkgs compiler and headers is a [mistake](https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5021925358) (though not a tragedy), but I also think reasonable people can argue both sides. I will let a willing co-maintainer to merge it as-is, or I am happy to merge an alternative with devendored dependencies. (I also think that other maintainers are capable to make the call on their own; I am not a final authority on llama-cpp. 😉)
