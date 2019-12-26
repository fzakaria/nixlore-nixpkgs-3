From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: forced change permissions
Date: Thu, 26 Dec 2019 12:01:09 +0000
Message-ID: <76174.c569046816@nixpkgs.nixlore.dev>
In-Reply-To: <76174@nixpkgs.nixlore.dev>
References: <76174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76174#issuecomment-569046816
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst: the tmpfiles rule is still wrong - it should be a lowercase `z`, and a `glob` pattern matching files - please see https://github.com/NixOS/nixpkgs/pull/76174#issuecomment-568287028

We're now making log files executable.

Can you post a fixup PR which does that?
