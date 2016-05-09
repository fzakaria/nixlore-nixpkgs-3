From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris doesn't build because tests fail
Date: Mon, 09 May 2016 23:08:03 +0000
Message-ID: <15314.c218015962@nixpkgs.nixlore.dev>
In-Reply-To: <15314@nixpkgs.nixlore.dev>
References: <15314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15314#issuecomment-218015962
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing the checker outputs is error messages, so test files that are supposed to check correctly expect no output.
