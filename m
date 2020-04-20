From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-setup fails to start
Date: Mon, 20 Apr 2020 14:16:15 +0000
Message-ID: <85515.c616583051@nixpkgs.nixlore.dev>
In-Reply-To: <85515@nixpkgs.nixlore.dev>
References: <85515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85515#issuecomment-616583051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a bug (likely a regression). I could reproduce it in a minimal test case:

https://github.com/NixOS/nixpkgs/commit/7ca2990a876c41cd94a26ee043ab0092386825ad#diff-dc66b3a8751266cd362dbf0fcd7e2fc9R124-R131
