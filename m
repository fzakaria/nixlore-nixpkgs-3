From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Refactor so we can upgrade PHP per platform
Date: Sat, 22 Sep 2018 18:31:10 +0000
Message-ID: <47162.c423764067@nixpkgs.nixlore.dev>
In-Reply-To: <47162@nixpkgs.nixlore.dev>
References: <47162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47162#issuecomment-423764067
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported this and the preceding updates to 18.09 in 26254699494..11aa1784b10 because currently php71 fails to build on darwin for 18.09.
