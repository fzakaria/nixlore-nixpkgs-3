From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeek: 2.5.5 -> 3.0.0
Date: Tue, 01 Oct 2019 21:30:31 +0000
Message-ID: <70046.r295899882@nixpkgs.nixlore.dev>
In-Reply-To: <70046@nixpkgs.nixlore.dev>
References: <70046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70046#pullrequestreview-295899882
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good! I did some light testing and the main executable worked as expected.


> >    Add caf to buildInputs and "-DCAF_ROOT_DIR=${caf}" to cmakeFlags, otherwise the internal version will be used adding unnecessary compilation time.
>
> unfortunately, I can't get it to built with the caf from nixpkgs

I think that is because `caf` got updated to 0.17 in the meantime, but `zeek` is still on 0.16..4

You can add to the list of maintainers.
