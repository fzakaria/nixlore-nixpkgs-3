From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to do NFSv4 with restricted exports?
Date: Mon, 01 Aug 2016 08:28:36 +0000
Message-ID: <14090.c236519564@nixpkgs.nixlore.dev>
In-Reply-To: <14090@nixpkgs.nixlore.dev>
References: <14090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14090#issuecomment-236519564
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels to me like your question lacks some info. Is this configuration on the same host or on three different hosts ?

Furthermore, could you look into /mnt/exported_data/b to see if it has the right content ? And in /export/b ? Have you looked into your /etc/exports, and yout /etc/fstabs on all these systems ?
