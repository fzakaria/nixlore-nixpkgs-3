From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBoxOVA does not work for more than 64gb baseImageSize
Date: Sun, 02 Jun 2019 09:35:43 +0000
Message-ID: <59867.c498015174@nixpkgs.nixlore.dev>
In-Reply-To: <59867@nixpkgs.nixlore.dev>
References: <59867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59867#issuecomment-498015174
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dfordivam could you open a bug upstream about cptofs being broken with images > 64GB? I doubt that's a nix-specific thing…
