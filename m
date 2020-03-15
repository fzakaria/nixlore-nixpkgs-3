From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: next-browser : UI is blank
Date: Sun, 15 Mar 2020 05:12:13 +0000
Message-ID: <81367.c599169030@nixpkgs.nixlore.dev>
In-Reply-To: <81367@nixpkgs.nixlore.dev>
References: <81367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81367#issuecomment-599169030
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A reliable fix seems to be to set `WEBKIT_DISABLE_COMPOSITING_MODE=1` in your environment
