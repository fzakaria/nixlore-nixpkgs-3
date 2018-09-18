From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `javax.smartcardio` in zulu broken due to hardcoded libpcsclite.so path
Date: Tue, 18 Sep 2018 15:45:35 +0000
Message-ID: <46840.c422446250@nixpkgs.nixlore.dev>
In-Reply-To: <46840@nixpkgs.nixlore.dev>
References: <46840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46840#issuecomment-422446250
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe use patchelf here?
