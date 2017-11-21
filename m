From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to enable enableOfficialBranding on Firefox?
Date: Tue, 21 Nov 2017 11:08:36 +0000
Message-ID: <31843.c345994050@nixpkgs.nixlore.dev>
In-Reply-To: <31843@nixpkgs.nixlore.dev>
References: <31843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31843#issuecomment-345994050
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building from source allows us to apply NixOS specific patches. For example, I want to create a NixOS module which requires https://bugzilla.mozilla.org/show_bug.cgi?id=1170092 I cannot apply that to the binary derivation.
