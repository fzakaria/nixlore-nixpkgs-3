From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug in fetchFromGithub
Date: Sun, 26 Jan 2020 20:18:07 +0000
Message-ID: <78538.c578538826@nixpkgs.nixlore.dev>
In-Reply-To: <78538@nixpkgs.nixlore.dev>
References: <78538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78538#issuecomment-578538826
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixed output derivations are not rebuilt when you change the arguments other than name and hash. This is made by-design and not considered as a bug.
