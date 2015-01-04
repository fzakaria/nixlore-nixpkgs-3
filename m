From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh : promptinit and compinit definition files not found
Date: Sun, 04 Jan 2015 11:38:34 +0000
Message-ID: <5571.c68629873@nixpkgs.nixlore.dev>
In-Reply-To: <5571@nixpkgs.nixlore.dev>
References: <5571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5571#issuecomment-68629873
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, confirmed with the bisect. Very strange! I don't see how adding a path could break anything... The change looks good to me. My configs are available in the repo above in case there's something different from my machine to yours
