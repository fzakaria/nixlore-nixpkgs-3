From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx -t -c: default configuration configured to write to read-only fs
Date: Sun, 22 Dec 2019 07:08:15 +0000
Message-ID: <34378.c568238187@nixpkgs.nixlore.dev>
In-Reply-To: <34378@nixpkgs.nixlore.dev>
References: <34378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34378#issuecomment-568238187
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst please run this command and recheck - `chown -R nginx:nginx /var/spool/nginx`
