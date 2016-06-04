From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-packages: update stable and unstable
Date: Sat, 04 Jun 2016 12:00:27 +0000
Message-ID: <15941.c223751871@nixpkgs.nixlore.dev>
In-Reply-To: <15941@nixpkgs.nixlore.dev>
References: <15941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15941#issuecomment-223751871
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done. btw, after your changes to emacs2nix, I have to manually `export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt` again, to make the export work. In the `nix-shell -A env`, `echo $SSL_CERT_FILE` returns `/no-cert-file.crt`. Doesn't in my regular shell, though. Unsure why.
