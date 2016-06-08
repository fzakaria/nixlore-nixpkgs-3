From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio realtime error with jackdbus integration
Date: Wed, 08 Jun 2016 09:40:29 +0000
Message-ID: <15851.c224539975@nixpkgs.nixlore.dev>
In-Reply-To: <15851@nixpkgs.nixlore.dev>
References: <15851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15851#issuecomment-224539975
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try uncommenting wantedBy, and add after = [ "pulseaudio.service" ].
