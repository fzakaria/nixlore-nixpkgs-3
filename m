From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSConnect does not work with GDM
Date: Sat, 20 Apr 2019 03:49:22 +0000
Message-ID: <59907.c485055854@nixpkgs.nixlore.dev>
In-Reply-To: <59907@nixpkgs.nixlore.dev>
References: <59907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59907#issuecomment-485055854
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine here. The extension requires a systemd service. Did you install it using `environment.systemPackages`? Though, I do not see why not doing that would still work under LightDM.
