From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchs3: allow to name the derivation output
Date: Tue, 01 May 2018 21:19:45 +0000
Message-ID: <39823.c385793868@nixpkgs.nixlore.dev>
In-Reply-To: <39823@nixpkgs.nixlore.dev>
References: <39823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39823#issuecomment-385793868
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, `baseNameOf` sounds good. If you do think it's being used widely though, changing the default is pretty awkward. Not really sure what to do about it though...
