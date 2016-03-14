From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Mon, 14 Mar 2016 12:17:58 +0000
Message-ID: <13901.c196286968@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-196286968
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the listenAddresses option, the default is to listen on localhost. But this looks unreleated to the error message you have: unable enable to create server credentials. Maybe there is some permission issue, try enable polkit?

Also I think some more options need to be enabled for avahi, like publish.addresses.
