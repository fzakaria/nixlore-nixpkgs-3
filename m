From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 4.19
Date: Wed, 09 Jan 2019 08:29:50 +0000
Message-ID: <48828.c452612412@nixpkgs.nixlore.dev>
In-Reply-To: <48828@nixpkgs.nixlore.dev>
References: <48828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48828#issuecomment-452612412
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner i found the cause of my issue. I can confirm that it is not the linux kernel but the missing xorg nvidia driver on my T480 causing the freezes.
