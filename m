From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.8 -> 1.1.9
Date: Sun, 09 Jun 2019 13:22:59 +0000
Message-ID: <61269.c500211927@nixpkgs.nixlore.dev>
In-Reply-To: <61269@nixpkgs.nixlore.dev>
References: <61269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61269#issuecomment-500211927
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit broke the sound on both of my nixos machines. pulse will no longer recognize any output devices, instead it only lists "Dummy Output".

Since alsa-lib has no listed maintainer, CC @MarcWeber @fps @AndersonTorres. Any idea how to debug this?
