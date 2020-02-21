From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: build only Linux
Date: Fri, 21 Feb 2020 11:55:44 +0000
Message-ID: <80710.c589623230@nixpkgs.nixlore.dev>
In-Reply-To: <80710@nixpkgs.nixlore.dev>
References: <80710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80710#issuecomment-589623230
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No go anyway, libfido2 doesn't play well with darwin's libtool.

Filled a bug in https://github.com/Yubico/libfido2/issues/127

Disabling darwin support for now.
