From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pstree is no longer supported on Darwin
Date: Mon, 20 May 2019 12:36:50 +0000
Message-ID: <61725.c493968717@nixpkgs.nixlore.dev>
In-Reply-To: <61725@nixpkgs.nixlore.dev>
References: <61725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61725#issuecomment-493968717
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was convinced `psmisc` was enabled on all unix platforms too but I fooled myself.
I'll revive classic pstree (with more stable sources) later today and remove the alias.
Thanks for raising the issue @lilyball
