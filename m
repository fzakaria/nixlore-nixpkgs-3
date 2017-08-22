From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avrgcclibc fails to build
Date: Tue, 22 Aug 2017 15:03:51 +0000
Message-ID: <28220.c324055049@nixpkgs.nixlore.dev>
In-Reply-To: <28220@nixpkgs.nixlore.dev>
References: <28220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28220#issuecomment-324055049
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh taking another look....this is kind of a hack-job derivation. This should be deleted and a normal cross compiled toolchain used in it's place. If you're not in too much of a rush, I can do that take care of that in the last column of https://github.com/NixOS/nixpkgs/projects/8
