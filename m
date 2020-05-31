From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sun, 31 May 2020 20:07:45 +0000
Message-ID: <76542.c636521976@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-636521976
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `networking.fqdn` might be an option - but I wonder what should be in there if `networking.domain` isn't set.

Regarding the release notes, the paragraph before that already explicitly mentions `networking.domain` and how things are combined, but it probably wouldn't hurt to add a specific action item to paragraph below.
