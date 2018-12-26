From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patches can be made broken right before application
Date: Wed, 26 Dec 2018 14:29:54 +0000
Message-ID: <52919.c449974273@nixpkgs.nixlore.dev>
In-Reply-To: <52919@nixpkgs.nixlore.dev>
References: <52919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52919#issuecomment-449974273
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try using `patchFlags = [ "--binary" ];`
