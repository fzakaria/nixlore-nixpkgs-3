From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.black tests fail on Darwin
Date: Mon, 24 Jun 2019 13:02:17 +0000
Message-ID: <63722.c505000153@nixpkgs.nixlore.dev>
In-Reply-To: <63722@nixpkgs.nixlore.dev>
References: <63722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63722#issuecomment-505000153
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smaret I doubt this has anything to do with black but rather with networking on mac OS in the sandbox.

This sounds related: https://github.com/NixOS/nixpkgs/issues/63072
