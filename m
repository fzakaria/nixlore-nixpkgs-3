From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: init at 2.1
Date: Thu, 02 Jul 2020 12:55:22 +0000
Message-ID: <88544.c652988738@nixpkgs.nixlore.dev>
In-Reply-To: <88544@nixpkgs.nixlore.dev>
References: <88544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88544#issuecomment-652988738
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you really need `makeWrapper`? Also, why is `perl` in `buildInputs` and not `nativeBuildInputs` ?
