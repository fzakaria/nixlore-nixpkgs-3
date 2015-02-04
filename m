From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary-cache-less folk suffers from source repository availability/structure variance
Date: Wed, 04 Feb 2015 16:24:33 +0000
Message-ID: <6102.c72885759@nixpkgs.nixlore.dev>
In-Reply-To: <6102@nixpkgs.nixlore.dev>
References: <6102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6102#issuecomment-72885759
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that could help here is to have a way for hydra to rebuild some newly chosen portion of the fixed output derivations every eval, to ensure we're testing these regularly. @edolstra is that something we might want?
