From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, nss: enable SSLKEYLOGFILE option
Date: Fri, 12 Oct 2018 16:27:18 +0000
Message-ID: <48204.c429383418@nixpkgs.nixlore.dev>
In-Reply-To: <48204@nixpkgs.nixlore.dev>
References: <48204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48204#issuecomment-429383418
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I agree, but the fact that other attacks are possible shouldn't stop us from minimizing the attack surface. This basically adds an easily accessible backdoor to NSS, which I don't think is a necessary feature since there are good alternatives for debugging TLS connections.
