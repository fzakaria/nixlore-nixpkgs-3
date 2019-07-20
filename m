From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slack: 3.4.2 -> 4.0.0
Date: Sat, 20 Jul 2019 12:08:32 +0000
Message-ID: <65084.c513462174@nixpkgs.nixlore.dev>
In-Reply-To: <65084@nixpkgs.nixlore.dev>
References: <65084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65084#issuecomment-513462174
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angristan you cant use ajax/fetch api on local fs in electron. You might be interested in this fix for slack-dark https://github.com/NixOS/nixpkgs/pull/65156
