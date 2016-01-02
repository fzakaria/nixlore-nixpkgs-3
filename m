From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.bash.enableCompletion = true; causes have: command not found on bash prompt
Date: Sat, 02 Jan 2016 16:43:15 +0000
Message-ID: <12080.c168405639@nixpkgs.nixlore.dev>
In-Reply-To: <12080@nixpkgs.nixlore.dev>
References: <12080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12080#issuecomment-168405639
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean? Packages that rely on `have` cannot be relied on to work with modern versions of bash completion because it's deprecated. The function is  now called `_have`. This has nothing to do with NixOS, that decision was made by the authors of `bash-completion`.
