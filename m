From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor module: add support for transparent proxy and dns
Date: Sat, 16 Sep 2017 14:18:34 +0000
Message-ID: <28939.c329971168@nixpkgs.nixlore.dev>
In-Reply-To: <28939@nixpkgs.nixlore.dev>
References: <28939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28939#issuecomment-329971168
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i removed `ClientRejectInternalAddresses` and `ClientDNSRejectInternalAddresses` as these are set by default and i added option for `AutomapHostsSuffixes`.
