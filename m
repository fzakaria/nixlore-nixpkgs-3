From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix cross compile (perl)
Date: Thu, 22 Nov 2018 21:32:45 +0000
Message-ID: <50926.c441122921@nixpkgs.nixlore.dev>
In-Reply-To: <50926@nixpkgs.nixlore.dev>
References: <50926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50926#issuecomment-441122921
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer this seems like a good-enough solution to me until we can get fixing shebangs right. This way openssl does not block us too much when improving the support in other areas.
