From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Thu, 24 May 2018 19:54:49 +0000
Message-ID: <40525.c391838898@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-391838898
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mboes this cannot be merged yet because the `tensorflow` update (#40689) doesn't build. 
We can merge this if we keep the old version as `bazel_0_12` and pin `tensorflow` to it. 
Or we can let this wait until #40689 is fixed. What do you prefer?
