From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: init at 2.1
Date: Thu, 02 Jul 2020 13:37:10 +0000
Message-ID: <88544.c653010354@nixpkgs.nixlore.dev>
In-Reply-To: <88544@nixpkgs.nixlore.dev>
References: <88544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88544#issuecomment-653010354
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, you might actually need `perl` in `buildInputs` if it's used to set the shebang; After all, it's required to run the script on the host.
