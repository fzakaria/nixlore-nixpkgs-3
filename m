From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 3.3.2 -> 3.3.4
Date: Tue, 19 Feb 2019 16:11:30 +0000
Message-ID: <56056.c465197276@nixpkgs.nixlore.dev>
In-Reply-To: <56056@nixpkgs.nixlore.dev>
References: <56056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56056#issuecomment-465197276
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I noticed this because when sending a transaction with < 3.3.3 the server returns a warning to the client telling it to upgrade due to a security vulnerability. So this is a fairly user visible improvement.
