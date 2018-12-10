From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache solr: CVE-2017-12629 & CVE-2017-3163
Date: Mon, 10 Dec 2018 14:37:29 +0000
Message-ID: <33876.c445837155@nixpkgs.nixlore.dev>
In-Reply-To: <33876@nixpkgs.nixlore.dev>
References: <33876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33876#issuecomment-445837155
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it let Solr API exposed or not though. If Riak search is exposed only to authenticated users on Riak admin backend then the exploit would be possible only for already-privileged users.

@cstrahan @mdaiter any idea here? (as `riak` maintainers)
