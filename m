From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib is missing GSettings
Date: Sat, 08 Jul 2023 14:07:57 +0000
Message-ID: <25351.c1627320695@nixpkgs.nixlore.dev>
In-Reply-To: <25351@nixpkgs.nixlore.dev>
References: <25351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25351#issuecomment-1627320695
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the simplest solution would be hardcoding the schema path in GTK itself. We now have semi-automated patch generating tooling (see evolution-data-server package for an example), I just have not gotten around to applying it to GTK yet.
