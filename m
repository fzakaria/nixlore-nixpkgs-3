From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protozero: 1.6.3 -> 1.6.4
Date: Mon, 19 Nov 2018 11:27:15 +0000
Message-ID: <50650.c439861726@nixpkgs.nixlore.dev>
In-Reply-To: <50650@nixpkgs.nixlore.dev>
References: <50650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50650#issuecomment-439861726
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested only one package depending on `protozero` (out of 2) but given the changelog I'm confident enough it shouldn't pose a problem for `osmium-tool`
You can still check `osmium-tool` from master with this change if you want to be sure, otherwise it's ok
