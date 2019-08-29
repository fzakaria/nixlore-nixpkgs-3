From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cage: init at 0.1.1
Date: Thu, 29 Aug 2019 17:21:59 +0000
Message-ID: <67652.c526281880@nixpkgs.nixlore.dev>
In-Reply-To: <67652@nixpkgs.nixlore.dev>
References: <67652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67652#issuecomment-526281880
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer You're right, that might improve the user experience. I didn't add it initially as it's optional and some users might disable it on a Wayland only setup but it seems like a good default and now it can also be overwritten to null.
