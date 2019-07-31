From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croc: init at 6.1.1
Date: Wed, 31 Jul 2019 21:43:00 +0000
Message-ID: <65622.c517033167@nixpkgs.nixlore.dev>
In-Reply-To: <65622@nixpkgs.nixlore.dev>
References: <65622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65622#issuecomment-517033167
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I have removed the `go.meta.platforms` statement from the derivation, as I understand it this is the correct choice. I have also made the adjustments to the `go.meta.longDescription` statement.
