From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Boost Updates
Date: Sun, 21 Sep 2014 22:15:36 +0000
Message-ID: <4085.c56314807@nixpkgs.nixlore.dev>
In-Reply-To: <4085@nixpkgs.nixlore.dev>
References: <4085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4085#issuecomment-56314807
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This is looking much better now. I think I've got almost everything that can be updated pushed forward. Some of these packages might require us to keep 1.55 though, as boost::optional and boost::variant were changed with boost 1.56 and break a lot of applications which rely on them heavily.
