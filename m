From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation.nixos.enable: Default to false
Date: Tue, 31 Mar 2020 15:06:02 +0000
Message-ID: <83871.c606685324@nixpkgs.nixlore.dev>
In-Reply-To: <83871@nixpkgs.nixlore.dev>
References: <83871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83871#issuecomment-606685324
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative solution is to have a the manual build from a pre-evaluated xml dump. This one could be periodically updated in nixpkgs. The only disadvantage is that you won't have options generated for your own modules.
