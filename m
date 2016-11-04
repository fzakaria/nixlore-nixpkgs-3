From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: adding a space to time.timeZone breaks NixOS
Date: Fri, 04 Nov 2016 01:57:25 +0000
Message-ID: <20115.c258326090@nixpkgs.nixlore.dev>
In-Reply-To: <20115@nixpkgs.nixlore.dev>
References: <20115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20115#issuecomment-258326090
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`time.timeZone` should be made a `types.enum` or at least have a `check` function that check the value set is a valid timezone.
