From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Mon, 02 Dec 2019 16:39:24 +0000
Message-ID: <36759.c560476267@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-560476267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About that dart handshake exception, not sure if it is relevant, but I had to add

    export DART_VM_OPTIONS=--root-certs-file=/etc/ssl/certs/ca-certificates.crt

in my `FHS` shell env for flutter to work.
