From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP Module Rdkafka
Date: Fri, 01 May 2020 19:45:09 +0000
Message-ID: <86463.c622535213@nixpkgs.nixlore.dev>
In-Reply-To: <86463@nixpkgs.nixlore.dev>
References: <86463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86463#issuecomment-622535213
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alebon It was a broken configure script, so I added a `substituteInPlace` to patch the script in the `postPhpize` argument.

I don't have any experience with Apache Kafka, but it's big and common enough to include I think. So I made a PR for it. :)
