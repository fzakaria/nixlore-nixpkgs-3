From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus bandwidth monitoring
Date: Wed, 21 Nov 2018 08:59:29 +0000
Message-ID: <50518.c440586697@nixpkgs.nixlore.dev>
In-Reply-To: <50518@nixpkgs.nixlore.dev>
References: <50518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50518#issuecomment-440586697
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was resolved my using the "rate" symbol in Prometheus in combination with the netdev collector as above without using snmp.
