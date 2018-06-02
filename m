From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache solr: CVE-2017-12629 & CVE-2017-3163
Date: Sat, 02 Jun 2018 17:48:59 +0000
Message-ID: <33876.c394104726@nixpkgs.nixlore.dev>
In-Reply-To: <33876@nixpkgs.nixlore.dev>
References: <33876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33876#issuecomment-394104726
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir thanks for pinging. I'll upgrade riak to 2.2.3. Sadly, we've got to ship with our own version: Riak requires a specific basho-linked version of solr.
