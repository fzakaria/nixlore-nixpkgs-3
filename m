From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Wed, 03 Aug 2016 17:51:56 +0000
Message-ID: <16641.c237314563@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-237314563
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, found it. 07fc652 breaks it again for me. Most likely the line mentioning `modesetting`.

This works for me:
https://github.com/Ptival/nixpkgs/commit/249217136aa3e03af13064c621ca4ce066c35536
