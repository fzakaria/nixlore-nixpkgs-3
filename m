From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Drop Qt 5.5 and Qt 5.7 from master
Date: Sat, 25 Mar 2017 09:50:30 +0000
Message-ID: <24299.c289201473@nixpkgs.nixlore.dev>
In-Reply-To: <24299@nixpkgs.nixlore.dev>
References: <24299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24299#issuecomment-289201473
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel afaik there is an applied qt-5.7-patch which enables qtmultimedia on darwin. We should diff 5.7 and 5.8 for such patches and take them over to 5.8 in order to have proper darwin support. e.g. #24139
