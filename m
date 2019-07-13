From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Sat, 13 Jul 2019 12:16:00 +0000
Message-ID: <60219.c511117607@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-511117607
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should do the big refactor to DNS challenges and `lego` in a separate PR and maybe even in a separate NixOS module. it's not worth keeping backwards compatibility with what we have currently I think. It might hamper us coming up with better designs. @mweinelt would you perhaps want to take a look at this PR?
