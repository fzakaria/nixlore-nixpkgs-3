From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: init at 2.3.3
Date: Wed, 29 Nov 2017 09:59:56 +0000
Message-ID: <32157.c347810439@nixpkgs.nixlore.dev>
In-Reply-To: <32157@nixpkgs.nixlore.dev>
References: <32157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32157#issuecomment-347810439
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a wrapper for `jq` you should also add `jq` to `propagatedBuildInputs` and that will take care of wrapping that into `$PATH`.
