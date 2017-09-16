From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spamassassin: sa-learn command does not work
Date: Sat, 16 Sep 2017 16:27:44 +0000
Message-ID: <29414.c329978902@nixpkgs.nixlore.dev>
In-Reply-To: <29414@nixpkgs.nixlore.dev>
References: <29414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29414#issuecomment-329978902
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti the more i think about your problem the more i think we should link to the `environment` used in `spamd` from /etc/spamassassin so you can just use that. it will also be consistent with what you had been using up to now.

so what solution would you prefer?
