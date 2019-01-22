From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernal panics when virtualbox installed
Date: Tue, 22 Jan 2019 05:24:32 +0000
Message-ID: <54450.c456275178@nixpkgs.nixlore.dev>
In-Reply-To: <54450@nixpkgs.nixlore.dev>
References: <54450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54450#issuecomment-456275178
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile you can try with an older or newer kernel via setting `boot.kernelPackages = linuxPackages_4_20  for instance.`
