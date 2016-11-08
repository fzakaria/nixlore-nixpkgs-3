From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mezzanine: fixes #19989
Date: Tue, 08 Nov 2016 20:32:36 +0000
Message-ID: <20152.c259251060@nixpkgs.nixlore.dev>
In-Reply-To: <20152@nixpkgs.nixlore.dev>
References: <20152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20152#issuecomment-259251060
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ohh, ok. Since the mezzanine version we have is so old and because it is not worked you can add `meta.broken = true;`. Leave it to a user of mezzanine to fix it.
