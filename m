From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enforce no ":" in "hashedPassword" (perhaps a check)
Date: Tue, 29 Dec 2015 07:22:21 +0000
Message-ID: <12008.c167738744@nixpkgs.nixlore.dev>
In-Reply-To: <12008@nixpkgs.nixlore.dev>
References: <12008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12008#issuecomment-167738744
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should rather check that the value is a valid hash. But this is documented in the description of the user module, I don't really see the need for a check here.
