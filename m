From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silver-searcher: avoid -lgcc_s on darwin
Date: Wed, 19 Mar 2014 22:18:04 +0000
Message-ID: <1930.c38114336@nixpkgs.nixlore.dev>
In-Reply-To: <1930@nixpkgs.nixlore.dev>
References: <1930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1930#issuecomment-38114336
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we merge the `multiple-outputs` branch, we should be able to safely just add `-lgcc_s` in the Linux stdenv and be done with this issue. For now, manually is the way to go.
