From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxmac fails to build due to missing CF functions
Date: Tue, 09 Oct 2018 18:20:19 +0000
Message-ID: <48065.c428297111@nixpkgs.nixlore.dev>
In-Reply-To: <48065@nixpkgs.nixlore.dev>
References: <48065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48065#issuecomment-428297111
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I patched those calls out of QT 4 but haven't gone and looked for other stuff that uses them.
