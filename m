From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle-2.12 not functioning
Date: Mon, 09 May 2016 14:43:17 +0000
Message-ID: <14931.c217884503@nixpkgs.nixlore.dev>
In-Reply-To: <14931@nixpkgs.nixlore.dev>
References: <14931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14931#issuecomment-217884503
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gradle tried to read the library from `$HOME/.gradle`. When I removed that it is working.
