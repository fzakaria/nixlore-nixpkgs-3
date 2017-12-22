From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrsc5: init at 20171129
Date: Fri, 22 Dec 2017 07:41:13 +0000
Message-ID: <32926.c353541243@nixpkgs.nixlore.dev>
In-Reply-To: <32926@nixpkgs.nixlore.dev>
References: <32926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32926#issuecomment-353541243
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback. I rewrote the expression. The new solution is now self contained,
less invasive, and does not create an unnecessary cross dependence to the faad2 package.
