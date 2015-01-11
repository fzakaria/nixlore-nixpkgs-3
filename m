From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'bower' utility is broken
Date: Sun, 11 Jan 2015 07:30:41 +0000
Message-ID: <5629.c69486266@nixpkgs.nixlore.dev>
In-Reply-To: <5629@nixpkgs.nixlore.dev>
References: <5629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5629#issuecomment-69486266
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a nix-channel --update and also nix-env --upgrade today, bower was still broken.  But after "nix-env -e bin-bower" and then "nix-env -i bin-bower", its working now.  Great!
