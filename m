From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: don't use grep -q, as it causes Broken pipe
Date: Wed, 13 Mar 2019 08:43:47 +0000
Message-ID: <56958.c472330358@nixpkgs.nixlore.dev>
In-Reply-To: <56958@nixpkgs.nixlore.dev>
References: <56958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56958#issuecomment-472330358
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig you are correct, it was rebuilding Qt because of `staging` branch. All is good on `master`.
