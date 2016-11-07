From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Mon, 07 Nov 2016 18:26:04 +0000
Message-ID: <20164.c258919048@nixpkgs.nixlore.dev>
In-Reply-To: <20164@nixpkgs.nixlore.dev>
References: <20164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164#issuecomment-258919048
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variable `result` is not used. The libraries `ppx_deriving` and `ounit` seem not needed: `ppx_tools` is enough.
