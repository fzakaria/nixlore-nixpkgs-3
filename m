From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Thu, 29 Jun 2017 18:14:53 +0000
Message-ID: <26924.c312051229@nixpkgs.nixlore.dev>
In-Reply-To: <26924@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#issuecomment-312051229
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a little time trying to use multiple outputs to reduce the amount of symlinkage into the environment. I am not sure why but I didn't make that work. I intended to leave that as-is for the purposes of this PR and I don't think that it poses a practical problem. Could be improved in the future when I have more experience with multiple outputs.
