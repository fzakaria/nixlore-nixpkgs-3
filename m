From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact does find Kontact/Plugin service type -> empty window
Date: Tue, 29 Jan 2019 09:38:01 +0000
Message-ID: <41426.c458472184@nixpkgs.nixlore.dev>
In-Reply-To: <41426@nixpkgs.nixlore.dev>
References: <41426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41426#issuecomment-458472184
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to narrow it down to `nixpkgs.kdeApplications.kontactinterface` for Kontact (and additionally     `kdeApplications.akonadi-mime` for KOrganizer to work, see #38887) to be present in environment.systemPackages.
That is a workaround, but a proper fix for the Kontact derivation itself would be welcome.
