From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo searches specific system directories for SSL certs
Date: Thu, 25 Feb 2016 11:15:01 +0000
Message-ID: <13414.c188734521@nixpkgs.nixlore.dev>
In-Reply-To: <13414@nixpkgs.nixlore.dev>
References: <13414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13414#issuecomment-188734521
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry -- I misunderstood this for another bug where SSL certs are not found for `fetchcargo`. I don't think this should be fixed -- `rust-openssl` honors usual `SSL_CERT_FILE` environment variable, so this would work on both NixOS and non-NixOS now.
