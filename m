From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.9.0 -> 0.14.0
Date: Fri, 11 Oct 2019 07:08:48 +0000
Message-ID: <62283.c540942616@nixpkgs.nixlore.dev>
In-Reply-To: <62283@nixpkgs.nixlore.dev>
References: <62283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62283#issuecomment-540942616
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick workaround for anybody who needs SSL and stumbles on this at the moment, you can use `certbot certonly` to generate a certificate and then move the fullchain and privkey into the acme folder.
