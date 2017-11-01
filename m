From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: disable POSIX compatibility
Date: Wed, 01 Nov 2017 04:40:58 +0000
Message-ID: <30483.r73383453@nixpkgs.nixlore.dev>
In-Reply-To: <30483@nixpkgs.nixlore.dev>
References: <30483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30483#pullrequestreview-73383453
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is the third known case of `POSIXLY_CORRECT` or `set -o posix` causing trouble, the previous was in https://github.com/NixOS/nixpkgs/issues/28255#issuecomment-330880310

Reviewed-by: orivej <orivej@users.noreply.github.com>
