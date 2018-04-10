From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is there a way to build Bootstrap on NixOS?
Date: Tue, 10 Apr 2018 13:59:31 +0000
Message-ID: <38683.c380108615@nixpkgs.nixlore.dev>
In-Reply-To: <38683@nixpkgs.nixlore.dev>
References: <38683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38683#issuecomment-380108615
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I currently understand about Nix/NixOS, either bundler should be patched, or all gems should be pre-packaged so they will somehow be passed the correct `-I` flags and their rpaths will be set to paths from Nix store. Am not sure either of these options is implemented. Probably there is a way to make this work still?
