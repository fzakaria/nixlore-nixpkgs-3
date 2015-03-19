From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: security update
Date: Thu, 19 Mar 2015 19:33:58 +0000
Message-ID: <6903.c83733134@nixpkgs.nixlore.dev>
In-Reply-To: <6903@nixpkgs.nixlore.dev>
References: <6903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6903#issuecomment-83733134
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your version does keep the cert-file patch for 1.0.1j, however I really don't think we should keep old versions of OpenSSL around (see https://github.com/NixOS/nixpkgs/commit/af3c4a2744bf1b9adc1c2ff56fe7f8266ddb4192).
