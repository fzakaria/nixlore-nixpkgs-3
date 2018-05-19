From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: wrap with cc-wrapper to provide location of headers
Date: Sat, 19 May 2018 20:22:08 +0000
Message-ID: <40746.c390430226@nixpkgs.nixlore.dev>
In-Reply-To: <40746@nixpkgs.nixlore.dev>
References: <40746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40746#issuecomment-390430226
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would lack glibc, but still.
Honestly, by reading cc-wrapper.sh I thought these variables only existed with an unpredictable `@infix_salt@`.
I am glad there is an easy solution.
