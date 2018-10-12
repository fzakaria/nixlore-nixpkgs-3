From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, nss: enable SSLKEYLOGFILE option
Date: Fri, 12 Oct 2018 13:47:08 +0000
Message-ID: <48204.c429331317@nixpkgs.nixlore.dev>
In-Reply-To: <48204@nixpkgs.nixlore.dev>
References: <48204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48204#issuecomment-429331317
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I don't think having this environment variable is more dangerous then allowing LD_PRELOAD or some environment variable that alters the ca bundle where an attacker can do the same shenanigans.
