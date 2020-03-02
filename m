From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim install fails with missing libluv.so.1
Date: Mon, 02 Mar 2020 09:47:06 +0000
Message-ID: <81206.c593314938@nixpkgs.nixlore.dev>
In-Reply-To: <81206@nixpkgs.nixlore.dev>
References: <81206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81206#issuecomment-593314938
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know why updating the luarocks dependency is so brittle? Is it possible to at least add a test so we don't regress again in the future?
