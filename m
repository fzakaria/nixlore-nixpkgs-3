From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: split utilities to a bin output
Date: Thu, 30 Aug 2018 20:37:36 +0000
Message-ID: <42193.c417458965@nixpkgs.nixlore.dev>
In-Reply-To: <42193@nixpkgs.nixlore.dev>
References: <42193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42193#issuecomment-417458965
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I didn't realize `buildInputs` and similar things use `dev` or `out` if possible, rather than just the default output. Now I've found `chooseDevOutputs` and that explains a few things... Okay, this seems great!
