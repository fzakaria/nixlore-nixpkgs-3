From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] A simple ADC downloader for upcoming darwin goodness
Date: Sun, 05 Oct 2014 06:41:23 +0000
Message-ID: <4327.c57928222@nixpkgs.nixlore.dev>
In-Reply-To: <4327@nixpkgs.nixlore.dev>
References: <4327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4327#issuecomment-57928222
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the bad email, was in a rush on my cellphone, but my point is just that the "installable automatically" principle is already broken for anything unfree (which refuses to install by default unless you change config), which all things going through `fetchadc` are by construction too. Considering how valuable this will be for those of us on darwin, I'd be inclined to push for it unless you really have a strong objection to it.
