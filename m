From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at A55 and 0.27.0
Date: Fri, 15 Mar 2019 04:20:38 +0000
Message-ID: <57034.c473153683@nixpkgs.nixlore.dev>
In-Reply-To: <57034@nixpkgs.nixlore.dev>
References: <57034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57034#issuecomment-473153683
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you want to init at 0.26.0 aka "old-engine"? It seems like this could be much simpler if we just wrote the derivation for one version.
