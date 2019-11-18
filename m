From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlpack: init at 3.2.1
Date: Mon, 18 Nov 2019 16:59:31 +0000
Message-ID: <73469.c555109188@nixpkgs.nixlore.dev>
In-Reply-To: <73469@nixpkgs.nixlore.dev>
References: <73469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73469#issuecomment-555109188
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the Ofborg failure is likely the builder running out of memory ? maybe because of `enableParallelBuilding` being set to true.
