From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura doesn't build if synctexSupport is set
Date: Wed, 31 Jul 2019 14:00:58 +0000
Message-ID: <65553.c516861838@nixpkgs.nixlore.dev>
In-Reply-To: <65553@nixpkgs.nixlore.dev>
References: <65553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65553#issuecomment-516861838
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option was introduced in b21329e0e04a7f7a6f37686f75ced7207750885e
I think we should just drop `synctexSupport = false` variant
