From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_env doens't load user's .pam_environment when home folder is encrypted with ecryptfs
Date: Thu, 05 Feb 2026 07:25:20 +0000
Message-ID: <63285.c3851518643@nixpkgs.nixlore.dev>
In-Reply-To: <63285@nixpkgs.nixlore.dev>
References: <63285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63285#issuecomment-3851518643
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, as ecryptfs is no longer present in Nixpkgs. For anyone finding this issue in the future, see https://github.com/NixOS/nixpkgs/pull/479934#issuecomment-3828886038 for migration steps.
