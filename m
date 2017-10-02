From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: 1.9.5 -> 2.0.0
Date: Mon, 02 Oct 2017 10:24:19 +0000
Message-ID: <30017.c333496369@nixpkgs.nixlore.dev>
In-Reply-To: <30017@nixpkgs.nixlore.dev>
References: <30017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30017#issuecomment-333496369
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this symlink is non-sense on darwin because darwin does use a different library extension. I think the root cause on os x is a different one.
