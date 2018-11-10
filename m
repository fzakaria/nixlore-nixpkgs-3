From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: 8.13 -> 8.14
Date: Sat, 10 Nov 2018 13:53:06 +0000
Message-ID: <50133.c437585345@nixpkgs.nixlore.dev>
In-Reply-To: <50133@nixpkgs.nixlore.dev>
References: <50133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50133#issuecomment-437585345
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I guess JRE is needed at runtime, so shouldn't it be in `buildInputs` rather than `nativeBuildInputs` ?
