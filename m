From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webassemblyjs tool suite: init at 1.7.8
Date: Wed, 17 Oct 2018 02:08:46 +0000
Message-ID: <45225.c430463882@nixpkgs.nixlore.dev>
In-Reply-To: <45225@nixpkgs.nixlore.dev>
References: <45225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45225#issuecomment-430463882
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, but HTTPS more or less only tells that some third-party over the internet saw you over a HTTP connection (at least with Let's Encrypt, some other CAs have different requirements), so basically what we're doing by pinning hashes and making contributor+ofborg review them is basically as secure as HTTPS, with the exception that there's no Certificate Transparency logs for hashes we insert :)

Anyway, thank you for the review!
