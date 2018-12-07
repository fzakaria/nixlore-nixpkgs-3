From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Fri, 07 Dec 2018 14:50:54 +0000
Message-ID: <51566.c445255450@nixpkgs.nixlore.dev>
In-Reply-To: <51566@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#issuecomment-445255450
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after some deeper look into pam, this is due to us misusing some oslogin modules in wrong management groups. I'll update this accordingly.
