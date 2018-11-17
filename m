From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh fails with packet_write_wait: Broken pipe after upgrade
Date: Sat, 17 Nov 2018 15:56:42 +0000
Message-ID: <50389.c439627159@nixpkgs.nixlore.dev>
In-Reply-To: <50389@nixpkgs.nixlore.dev>
References: <50389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50389#issuecomment-439627159
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dtzWill! Setting IPQoS sorted it. And yes, I'm running on top of vmware.
