From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.bash.enableCompletion = true; causes have: command not found on bash prompt
Date: Sat, 02 Jan 2016 10:50:47 +0000
Message-ID: <12080.c168379553@nixpkgs.nixlore.dev>
In-Reply-To: <12080@nixpkgs.nixlore.dev>
References: <12080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12080#issuecomment-168379553
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`have` is deprecated. Try running `bash --debug` to see where it is coming from.
