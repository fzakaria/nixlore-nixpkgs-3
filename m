From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Mon, 12 Jan 2015 13:27:18 +0000
Message-ID: <5542.c69569083@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-69569083
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about services.mysqls.<name>? Then we could stay backward compatible (services.mysql)
