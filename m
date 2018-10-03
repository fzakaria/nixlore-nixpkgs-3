From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: khelpcenter doesn't execute on a non-KDE system
Date: Wed, 03 Oct 2018 05:30:41 +0000
Message-ID: <47698.c426516401@nixpkgs.nixlore.dev>
In-Reply-To: <47698@nixpkgs.nixlore.dev>
References: <47698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47698#issuecomment-426516401
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I just add `kdeApplications.khelpcenter` to `environment.systemPackages`, then yes, with the same error message.
