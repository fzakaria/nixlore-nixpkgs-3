From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add namespace support to Wireguard module
Date: Sat, 09 Nov 2019 11:02:10 +0000
Message-ID: <71510.c552089283@nixpkgs.nixlore.dev>
In-Reply-To: <71510@nixpkgs.nixlore.dev>
References: <71510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71510#issuecomment-552089283
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed the options:

* `creationNamespace` -> `socketNamespace`
* `destinationNamespace` -> `interfaceNamespace`

The naming [comes from](https://github.com/NixOS/nixpkgs/pull/60983#issuecomment-493675579) @zx2c4 himself, and trades visual descriptiveness for technical accuracy.
