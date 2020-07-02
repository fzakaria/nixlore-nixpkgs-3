From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: init at 2.1
Date: Thu, 02 Jul 2020 13:02:25 +0000
Message-ID: <88544.c652992180@nixpkgs.nixlore.dev>
In-Reply-To: <88544@nixpkgs.nixlore.dev>
References: <88544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88544#issuecomment-652992180
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you really need `makeWrapper`? Also, why is `perl` in `buildInputs` and not `nativeBuildInputs` ?

You're right, I based this on another perl package which include it as a `buildInputs` and this was before I even knew the difference between `nativeBuildInputs` and `buildInputs`.
