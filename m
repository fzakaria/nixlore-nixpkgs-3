From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv-setup: fix substituteAll with set -eu
Date: Thu, 31 Aug 2017 18:00:34 +0000
Message-ID: <28799.c326375319@nixpkgs.nixlore.dev>
In-Reply-To: <28799@nixpkgs.nixlore.dev>
References: <28799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28799#issuecomment-326375319
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what https://github.com/NixOS/nixpkgs/commit/9e0d0423fe4a97d339addc8b7bd7f8ac8677c2a9 and [1] above tried to do, but `env` on Darwin does not understand `-0`.
