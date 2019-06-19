From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: 1.13.0 -> 1.13.1
Date: Wed, 19 Jun 2019 13:19:22 +0000
Message-ID: <63260.c503557129@nixpkgs.nixlore.dev>
In-Reply-To: <63260@nixpkgs.nixlore.dev>
References: <63260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63260#issuecomment-503557129
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to "disable" kpmcore 

We can always set meta.broken if the qt version is too old but an update to the latest version might just fix it.

Cc: @volth @matthewbauer
