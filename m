From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On `environment.systemVariables`
Date: Sun, 15 Jun 2014 20:58:38 +0000
Message-ID: <2953.c46127711@nixpkgs.nixlore.dev>
In-Reply-To: <2953@nixpkgs.nixlore.dev>
References: <2953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2953#issuecomment-46127711
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, cool.
Just got an idea and decided to share it, didn't check the git log =).

Then this issue is reduced to
1. Reorganise shell exporting code.
2. Consider leaving `pam_env` only in `sudo`'s pam module.
