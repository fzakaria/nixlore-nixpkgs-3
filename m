From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: Fix libusb segmentation faults on Darwin
Date: Tue, 03 Oct 2017 06:00:32 +0000
Message-ID: <30045.c333747698@nixpkgs.nixlore.dev>
In-Reply-To: <30045@nixpkgs.nixlore.dev>
References: <30045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30045#issuecomment-333747698
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej The build itself was fine but libusb enumeration failed. https://gist.github.com/adisbladis/8534f3a59835db39925ab73724a2ea2a

It was not reproducible across all machines (I tested on 2 different ones). This fixes it on the machine that could reproduce the issue.
