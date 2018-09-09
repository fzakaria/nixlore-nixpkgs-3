From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NewtonsoftJson: only build Newtonsoft.Json.csproj
Date: Sun, 09 Sep 2018 18:12:08 +0000
Message-ID: <46425.c419734108@nixpkgs.nixlore.dev>
In-Reply-To: <46425@nixpkgs.nixlore.dev>
References: <46425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46425#issuecomment-419734108
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks. Note that this just avoids building the unit tests of Newtonsoft.Json. It's not ideal, but I couldn't find another way. I think it won't affect other packages though.
