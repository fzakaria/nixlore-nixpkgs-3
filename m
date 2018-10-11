From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: Could not install packages due to an EnvironmentError
Date: Thu, 11 Oct 2018 03:47:19 +0000
Message-ID: <48146.c428810827@nixpkgs.nixlore.dev>
In-Reply-To: <48146@nixpkgs.nixlore.dev>
References: <48146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48146#issuecomment-428810827
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting the source to a local one lets scm generate a proper version. I am not sure why fetching from github failed. It doesn't seem to be a nixpkgs error though thus closing.
