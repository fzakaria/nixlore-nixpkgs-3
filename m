From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] update NixOS fdisk instructions based on my flow (18.03)
Date: Thu, 06 Sep 2018 19:38:21 +0000
Message-ID: <45478.c419216287@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478#issuecomment-419216287
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon start, `gdisk` will attempt to convert any existing from MBR or BSD disklabels into a GPT. Then using the `o` function you can clean out that GPT to start anew.
