From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
Date: Sun, 19 Jun 2016 05:18:35 +0000
Message-ID: <16327.c226980153@nixpkgs.nixlore.dev>
In-Reply-To: <16327@nixpkgs.nixlore.dev>
References: <16327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16327#issuecomment-226980153
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be solved by NO_AT_BRIDGE=1,  but this's temporary hack.
