From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flexget: Bump version to 1.2.201
Date: Fri, 10 Oct 2014 08:16:47 +0000
Message-ID: <4421.c58625565@nixpkgs.nixlore.dev>
In-Reply-To: <4421@nixpkgs.nixlore.dev>
References: <4421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4421#issuecomment-58625565
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. We should probably make one dateutil package and have different derivation based on `isPy3k` attribute
