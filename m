From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autotrace: init at 0.31.1
Date: Fri, 30 Jun 2017 14:34:41 +0000
Message-ID: <26026.c312283728@nixpkgs.nixlore.dev>
In-Reply-To: <26026@nixpkgs.nixlore.dev>
References: <26026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26026#issuecomment-312283728
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I fixed the pstoedit issue (this was just because it is based on an autodated pstoedit. Additionally, we had a bug in our pstoedit packaging fixed in 3ab280808c9e5ea0c62be05bda47a5d137baf862). 

I have no idea why it depends on libpng16 though.
