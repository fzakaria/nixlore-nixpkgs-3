From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Thu, 12 Dec 2019 22:00:22 +0000
Message-ID: <75472.c565206192@nixpkgs.nixlore.dev>
In-Reply-To: <75472@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#issuecomment-565206192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace If I recall correctly from my experiments with the interface, it also does some validation. Most notably whether the command referenced in `Exec` is in `PATH`.
