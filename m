From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: 1.1.82.0 -> 1.1.85
Date: Thu, 01 Nov 2018 20:42:36 +0000
Message-ID: <48861.c435180162@nixpkgs.nixlore.dev>
In-Reply-To: <48861@nixpkgs.nixlore.dev>
References: <48861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48861#issuecomment-435180162
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how this can build successfully given that the tag on upstream GH repo actually is `sdk-1.1.85.0` (with dot zero at the end) and this is fetching `sdk-1.1.85` ...

fetchgit fetches the first tag that matches the given rev or something? That would be wrong and dangerous.
