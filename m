From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Thu, 26 Nov 2020 20:19:02 +0000
Message-ID: <35464.c734466026@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-734466026
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your config is correct: It must be gpg is looking for the agent socket in the wrong place, somehow.
Do you happen to have `GNUPGHOME` set? That can cause [problems](https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549095697).
