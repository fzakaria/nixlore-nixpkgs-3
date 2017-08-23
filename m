From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qml not installed for qtcharts
Date: Wed, 23 Aug 2017 15:02:37 +0000
Message-ID: <28343.c324364578@nixpkgs.nixlore.dev>
In-Reply-To: <28343@nixpkgs.nixlore.dev>
References: <28343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28343#issuecomment-324364578
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `qtcharts` does not list any `qtdeclarative` dependency, so it is built without.
