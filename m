From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: 1.40 -> 1.45
Date: Wed, 06 Mar 2019 07:54:12 +0000
Message-ID: <56936.c470005454@nixpkgs.nixlore.dev>
In-Reply-To: <56936@nixpkgs.nixlore.dev>
References: <56936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56936#issuecomment-470005454
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per #33147, the additional source is not necessary if this is compiled with jdk 8u144, but adding in an override for the JDK version seems much more complex.
