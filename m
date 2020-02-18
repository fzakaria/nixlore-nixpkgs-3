From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Tue, 18 Feb 2020 15:36:00 +0000
Message-ID: <79877.c587522044@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-587522044
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I'd guess it's because the other arguments were not available, due to `intersectAttrs`. With the new function those will be available. Does anyone know the reason(s) behind this discouragement?
