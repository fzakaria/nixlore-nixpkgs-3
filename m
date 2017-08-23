From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qml not installed for qtcharts
Date: Wed, 23 Aug 2017 07:17:10 +0000
Message-ID: <28343.c324243099@nixpkgs.nixlore.dev>
In-Reply-To: <28343@nixpkgs.nixlore.dev>
References: <28343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28343#issuecomment-324243099
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel do you have an idea what could be missing from `qtcharts.nix`? `qtgraphicaleffects.nix` installs QML files but has no dedicated instruction to make that happen.
