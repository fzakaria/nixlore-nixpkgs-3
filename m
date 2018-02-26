From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avro-c: init at 1.8.2
Date: Mon, 26 Feb 2018 22:21:16 +0000
Message-ID: <35658.c368671883@nixpkgs.nixlore.dev>
In-Reply-To: <35658@nixpkgs.nixlore.dev>
References: <35658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35658#issuecomment-368671883
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you have to patch shebangs before in `postPatch` phase using `patchShebangs .`
https://github.com/apache/avro/blob/master/lang/c/version.sh#L1
