From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] V8 6.2.414.15
Date: Tue, 26 Sep 2017 08:09:20 +0000
Message-ID: <29726.c332120279@nixpkgs.nixlore.dev>
In-Reply-To: <29726@nixpkgs.nixlore.dev>
References: <29726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29726#issuecomment-332120279
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it was broken by commit b0280f598e4b3f6ebf33ad2115734e4735df443a

... which splited pg-config into a separate, new build output "dev"

Update: created a separate PR for that fix
