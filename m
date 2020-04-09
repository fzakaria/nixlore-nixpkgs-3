From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: create certificates in subdirectory
Date: Thu, 09 Apr 2020 07:34:22 +0000
Message-ID: <84781.c611378583@nixpkgs.nixlore.dev>
In-Reply-To: <84781@nixpkgs.nixlore.dev>
References: <84781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84781#issuecomment-611378583
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose one could symlink /var/lib/acme/.lego/accounts/ to /var/lib/acme/.lego/<cert>/accounts/ ? Than only one account is created.
