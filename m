From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala: Bump up version from 2.11.2 to 2.11.4
Date: Sun, 02 Nov 2014 00:00:36 +0000
Message-ID: <4753.c61388540@nixpkgs.nixlore.dev>
In-Reply-To: <4753@nixpkgs.nixlore.dev>
References: <4753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4753#issuecomment-61388540
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I wrote the expression, two tarballs http://downloads.typesafe.com/scala/2.11.4/scala-2.11.4.tgz and http://www.scala-lang.org/files/archive/scala-2.11.4.tgz had different hash values (1140... and 0irm...) and lengths (26509669 and 26509655) while the tarballs have exactly same contents. I guess that it result from compression parameters, file metadata, tar+gz version, or file order.
