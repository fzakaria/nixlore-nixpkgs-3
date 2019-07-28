From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/unifi: http://localhost:8443 returns invalid response, binary string
Date: Sun, 28 Jul 2019 12:10:38 +0000
Message-ID: <65389.c515757518@nixpkgs.nixlore.dev>
In-Reply-To: <65389@nixpkgs.nixlore.dev>
References: <65389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65389#issuecomment-515757518
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 28-07-2019 02:23, Justin Humm wrote:
>Actually as I see the situation, this isn't a bug imo. It's just that both HTTP and HTTPS use non-standard ports and therefore make the http-https mishap more easy. When I access `http://example.com:443/` I also get miscellaneous errors on many sites.
Alright. This issue can be closed as far as I am concerned.
