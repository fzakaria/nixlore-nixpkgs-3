From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] os-prober: add missing dmraid, lvm2 dependencies
Date: Thu, 02 Jan 2020 22:03:34 +0000
Message-ID: <76843.c570369678@nixpkgs.nixlore.dev>
In-Reply-To: <76843@nixpkgs.nixlore.dev>
References: <76843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76843#issuecomment-570369678
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
Can you also add dmraid as you mentionned ?
Grepping "if type" in os-prober suggests we could also add lsblk.
I don't know where log-output comes from, and it looks non-essential.

For people missing context:
Fixes #76690
