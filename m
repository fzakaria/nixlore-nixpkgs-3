From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.3.1 -> 11.4.0
Date: Tue, 23 Oct 2018 10:40:20 +0000
Message-ID: <48867.c432194912@nixpkgs.nixlore.dev>
In-Reply-To: <48867@nixpkgs.nixlore.dev>
References: <48867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48867#issuecomment-432194912
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failure looks like a builder-specific problem (lack of resources). Let's try again.
@GrahamcOfBorg build gitlab-runner
