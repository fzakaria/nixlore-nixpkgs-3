From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages xray: init at 0.6.0
Date: Sun, 30 Aug 2015 06:47:16 +0000
Message-ID: <9518.c136092601@nixpkgs.nixlore.dev>
In-Reply-To: <9518@nixpkgs.nixlore.dev>
References: <9518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9518#issuecomment-136092601
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas xray runs on all platforms except PyPy. But because the dependency numpy already doesn't run on PyPy, there's no need to set the disabled flag.
