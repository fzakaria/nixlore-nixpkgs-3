From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-ergo: 1.30->2.2.0, ocplib-simplex: 0.3->0.4
Date: Sat, 13 Oct 2018 14:55:17 +0000
Message-ID: <48175.c429548393@nixpkgs.nixlore.dev>
In-Reply-To: <48175@nixpkgs.nixlore.dev>
References: <48175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48175#issuecomment-429548393
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve removed the patch (thanks for pointing this out, I wasn’t aware that you could override variables like that), removed the override and added `num` to the build-inputs.
