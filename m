From: "kmcopper" <kmcopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zpool-trim.service: Enable choosing pools
Date: Wed, 01 Apr 2020 14:49:56 +0000
Message-ID: <73322.c607294967@nixpkgs.nixlore.dev>
In-Reply-To: <73322@nixpkgs.nixlore.dev>
References: <73322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73322#issuecomment-607294967
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still useful to prevent the errors from happening in the first place. This can also speed up the loop if you only want specific pools trimmed.
