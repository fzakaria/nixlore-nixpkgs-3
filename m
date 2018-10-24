From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox GUI unresponsive
Date: Wed, 24 Oct 2018 16:36:08 +0000
Message-ID: <49039.c432732537@nixpkgs.nixlore.dev>
In-Reply-To: <49039@nixpkgs.nixlore.dev>
References: <49039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49039#issuecomment-432732537
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the off chance it's caused by lost run-user directory: Check if `systemctl --user` has a `run-user-1100.mount` (or whatever your UID is).
