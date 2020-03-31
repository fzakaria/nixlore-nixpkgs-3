From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tevent: pytalloc-util not found
Date: Tue, 31 Mar 2020 01:40:15 +0000
Message-ID: <82489.c606346435@nixpkgs.nixlore.dev>
In-Reply-To: <82489@nixpkgs.nixlore.dev>
References: <82489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82489#issuecomment-606346435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like regression in d617e54692507f31b1c546ad6221e7f96aa1b6dc. We need to build talloc with Python 3 too.
