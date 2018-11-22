From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera crashes when saving an image
Date: Thu, 22 Nov 2018 12:32:52 +0000
Message-ID: <47968.c441016844@nixpkgs.nixlore.dev>
In-Reply-To: <47968@nixpkgs.nixlore.dev>
References: <47968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47968#issuecomment-441016844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `wrapGAppsHook` should be enough to get rid of “No GSettings schemas are installed on the system” error. Are you sure the error is the same after adding it and rebuilding?
