From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update node packages
Date: Sat, 11 Jun 2016 00:33:38 +0000
Message-ID: <16137.c225325523@nixpkgs.nixlore.dev>
In-Reply-To: <16137@nixpkgs.nixlore.dev>
References: <16137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16137#issuecomment-225325523
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rickynils: remarkjs is broken (with or without this PR). Its dependency `nodePackages.phantomjs` tries to download some binary during build and fails.
