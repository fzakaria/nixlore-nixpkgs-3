From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-manager: replace hardcoded path to ping
Date: Wed, 23 Mar 2016 14:45:13 +0000
Message-ID: <14155.c200375578@nixpkgs.nixlore.dev>
In-Reply-To: <14155@nixpkgs.nixlore.dev>
References: <14155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14155#issuecomment-200375578
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly I haven't seen those `ping` error messages. I suppose you can reproduce this -- could you try to replace hardcoded path with `${inetutils}/bin/ping` and see if it works?

Also, please rename commit to "network-manager: replace path to ping` (per our guidelines).
